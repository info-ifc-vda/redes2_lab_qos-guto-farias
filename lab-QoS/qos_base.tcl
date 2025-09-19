# qos_base.tcl
# Base para simulações de QoS (adaptado para o seu laboratório)
set ns [new Simulator]
set nf [open base_output.nam w]
$ns namtrace-all $nf
set tr [open base_output.tr w]
$ns trace-all $tr

proc finish {} {
    global ns nf tr
    $ns flush-trace
    close $nf
    close $tr
    exec nam base_output.nam &
    puts "Simulação concluída. Arquivos base_output.nam e base_output.tr gerados."
    exit 0
}

proc create_link {node1 node2 bw delay queue_type} {
    global ns
    $ns duplex-link $node1 $node2 $bw $delay $queue_type
}

proc configure_priority_queue {node1 node2 queue_limit} {
    global ns
    $ns queue-limit $node1 $node2 $queue_limit
    # Nota: prioridade via PriorityQueue depende da versão do NS2 instalada.
    # Em muitos ambientes pode ser necessário código adicional para usar filas prioritárias.
}

# Parâmetros globais
set default_bw "1Mb"
set default_delay "10ms"
set default_queue "DropTail"
