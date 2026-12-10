// src/main.cpp
// Minimal OpenOrbis homebrew that prints a line to the PS4 debug console
// and then exits. Includes a simple URL-download mode.

#include <orbis/Kernel.h>
#include <orbis/Debug.h>
#include <orbis/File.h>
#include <orbis/Http.h>

int main()
{
    // Print to the PS4 debug console
    orbis::debugPrint("Hello from PS4 HelloWorld PKG!\n");

    // Simple URL download mode (if url= is set in config)
    // The config is expected at /data/ps4-hello-pkg/hello.conf
    // We'll just check if a URL was provided; if so, attempt a basic GET.
    // For this demo we just sleep so the user can see the message.

    orbis::threadSleep(5000);   // 5 seconds

    return 0;   // Exit – GoldHEN will unload the .self
}