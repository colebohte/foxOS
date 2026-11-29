// Operating System written in Not Awesome Script

#license
    msg This program is free software: you can redistribute it and/or modify
    msg it under the terms of the GNU General Public License as published by
    msg the Free Software Foundation, either version 3 of the License, or
    msg (at your option) any later version.
    msg 
    msg This program is distributed in the hope that it will be useful,
    msg but WITHOUT ANY WARRANTY; without even the implied warranty of
    msg MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    msg GNU General Public License for more details.
    msg 
    msg You should have received a copy of the GNU General Public License
    msg along with this program.  If not, see <https://www.gnu.org/licenses/>.
quit

#licenseconditions
    msg You may redistribute copies of the software under the terms of the GNU General Public License.
    msg You may modify your copy or copies of the software or any portion of it, thus forming a work based on the software, and copy and distribute such modifications or work under the terms of the GNU General Public License.
    msg You may copy and distribute the software (or a portion or derivative of it, under the terms of the GNU General Public License) in object code or executable form under the terms of Sections 4 and 5 of the GNU General Public License.
    msg You may not copy, modify, sublicense, or distribute the software except as expressly provided under this license.
    msg Any attempt otherwise to copy, modify, sublicense or distribute the software is void, and will automatically terminate your rights under this license.
    msg
    msg You are not required to accept this license, since you have not signed it. However, nothing else grants you permission to modify or distribute the software or its derivative works. These actions are prohibited by law if you do not accept this license. Therefore, by modifying or distributing the software (and its derivative works), you indicate your acceptance of this license to do so, and all its terms and conditions for copying, distributing or modifying the software or works based on it.
quit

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


// --- Kernel Start Sequence ---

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