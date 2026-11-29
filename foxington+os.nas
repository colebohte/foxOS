// Operating System written in Not Awesome Script

#onJoin
    msg Please wait...
    delay 500

    // cmd clear
    // ^^^^^^^^^ Disabled for now just for testing purposes. Will be re-enabled later.

    gui barSize 1
    gui barColor 000000
    gui hand false
    gui hotbar false
    gui crosshair false

    msg https://github.com/colebohte/foxOS
    msg This program comes with ABSOLUTELY NO WARRANTY; for details type `/input license'. This is free software, and you are welcome to redistribute it under certain conditions; type `/input licenseconditions' for details.

    msg Starting kernel...
    call #kernel.init
quit

// ==== Commands ====

// --- Print Library ---

#printf
    // Default text colour is %7 (Silver)
    msg {runArg1}
quit


// --- Logging Library ---

#log.info
    call #printf|%f[%7INFO%f] %f{runArg1}
quit

#log.ok
    call #printf|&f[&aOK&f] %f{runArg1}
quit

#log.warn
    call #printf|&f[&eWARN&f] %f{runArg1}
quit

#log.error
    call #printf|&f[&cERROR&f] %f{runArg1}
quit

#log.fail
    call #printf|&f[&4FAIL&f] %f{runArg1}
quit

#log.fatal
    call #printf|&f[&8FATAL&f] %f{runArg1}
quit




#kernel.init
    msg %7************
    msg %7foxOS Kernel 1.00
    msg %7(c) Foxington 2026
    msg %7************
    
    call #log.info|Starting system services...
    call #log.info|Waiting for file system service...
quit

#input
    call #log.{runArg1}|{runArg2}
quit