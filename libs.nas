using allow_include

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