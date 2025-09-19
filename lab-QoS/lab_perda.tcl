# lab_perda.tcl - simulação com perda (ErrorModel)
source qos_base.tcl

set n0 [$ns node]
set n1 [$ns node]

create_link $n0 $n1 $default_bw $default_delay $default_queue

# Modelo de erro: ajuste rate_ para controlar perda
set em [new ErrorModel]
$em set rate_ 1e-3   ;# exemplo: 1 em cada 1000 bits (ajuste conforme necessidade)
$em set unit_ bit

$ns lossmodel $em $n0 $n1
$ns lossmodel $em $n1 $n0

# UDP CBR (tolerante a perdas)
set udp0 [new Agent/UDP]
$ns attach-agent $n0 $udp0
set cbr0 [new Application/Traffic/CBR]
$cbr0 attach-agent $udp0
$cbr0 set packetSize_ 500
$cbr0 set interval_ 0.01

set null0 [new Agent/Null]
$ns attach-agent $n1 $null0
$ns connect $udp0 $null0

# TCP (intolerante a perdas)
set tcp0 [new Agent/TCP]
$ns attach-agent $n0 $tcp0
set ftp0 [new Application/FTP]
$ftp0 attach-agent $tcp0

set sink0 [new Agent/TCPSink]
$ns attach-agent $n1 $sink0
$ns connect $tcp0 $sink0

# Agendamento
$ns at 0.5 "$cbr0 start"
$ns at 0.5 "$ftp0 start"
$ns at 4.5 "$cbr0 stop"
$ns at 4.5 "$ftp0 stop"
$ns at 5.0 "finish"

$ns run
