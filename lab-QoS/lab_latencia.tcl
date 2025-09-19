# lab_latencia.tcl - simulação de latência
source qos_base.tcl

set n0 [$ns node]
set n1 [$ns node]

# experimente mudar este valor para 10ms, 100ms, 500ms
set link_delay "100ms"
create_link $n0 $n1 $default_bw $link_delay $default_queue

# Agentes e aplicação CBR (UDP)
set udp0 [new Agent/UDP]
$ns attach-agent $n0 $udp0

set cbr0 [new Application/Traffic/CBR]
$cbr0 attach-agent $udp0
$cbr0 set packetSize_ 1000
$cbr0 set interval_ 0.01 ;# 100 pacotes/s

set null0 [new Agent/Null]
$ns attach-agent $n1 $null0

# Identificação (fid para rastrear)
$udp0 set class_ 0

$ns connect $udp0 $null0

# Agendamento
$ns at 0.5 "$cbr0 start"
$ns at 4.5 "$cbr0 stop"
$ns at 5.0 "finish"

# Executa
$ns run
