# lab_throughput_responsividade.tcl
source qos_base.tcl
$ns color 1 blue
$ns color 2 red

set n0 [$ns node]
set n1 [$ns node]
set n2 [$ns node]
set n3 [$ns node]

create_link $n0 $n1 "10Mb" "10ms" $default_queue
create_link $n1 $n2 "10Mb" "10ms" $default_queue
create_link $n1 $n3 "10Mb" "10ms" $default_queue

# FTP (TCP) - alto throughput
set tcp_ftp [new Agent/TCP]
$ns attach-agent $n0 $tcp_ftp
$tcp_ftp set fid_ 1

set ftp [new Application/FTP]
$ftp attach-agent $tcp_ftp

set sink_ftp [new Agent/TCPSink]
$ns attach-agent $n2 $sink_ftp
$ns connect $tcp_ftp $sink_ftp

# Ping (Agent/Ping) - responsividade
set ping_agent [new Agent/Ping]
$ns attach-agent $n0 $ping_agent
$ping_agent set fid_ 2

set ping_sink [new Agent/Ping]
$ns attach-agent $n3 $ping_sink
$ns connect $ping_agent $ping_sink

# Agendamento
$ns at 0.5 "$ftp start"
# envia pings repetidos
set t 1.0
for {set i 0} {$i < 10} {incr i} {
    $ns at $t "$ping_agent send"
    set t [expr {$t + 0.3}]
}
$ns at 4.5 "$ftp stop"
$ns at 5.0 "finish"

$ns run
