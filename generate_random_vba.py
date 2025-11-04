import os
import random
import string

# VBA code content
vba_content = '''Sub FillCellsUsingLoops()
    ' Declare variables
    Dim i As Integer
    Dim j As Integer
    Dim ws As Worksheet
    
    ' Set the worksheet (using ActiveSheet or create a new one)
    Set ws = ActiveSheet
    
    ' Fill cells using nested loops
    ' Outer loop for rows (1 to 10)
    For i = 1 To 10
        ' Inner loop for columns (A to E, which are columns 1 to 5)
        For j = 1 To 5
            ' Fill each cell with a value that combines row and column numbers
            ws.Cells(i, j).Value = "R" & i & "C" & j
        Next j
    Next i
    
    ' Additional example: Fill a column using a single loop
    For i = 1 To 15
        ws.Cells(i, 7).Value = "Row " & i ' Column G (7th column)
    Next i
    
    ' Another example: Fill diagonal cells
    For i = 1 To 8
        ws.Cells(i, i).Interior.Color = RGB(200, 200, 200) ' Gray background for diagonal
        ws.Cells(i, i).Value = "Diag " & i
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub

' Alternative example with different types of loops
Sub FillWithDifferentLoops()
    Dim counter As Integer
    Dim ws As Worksheet
    
    Set ws = ActiveSheet
    
    ' Using Do While loop
    counter = 1
    Do While counter <= 5
        ws.Cells(counter, 8).Value = "Do While " & counter ' Column H
        counter = counter + 1
    Loop
    
    ' Using Do Until loop
    counter = 1
    Do Until counter > 5
        ws.Cells(counter, 9).Value = "Do Until " & counter ' Column I
        counter = counter + 1
    Loop
    
    ' Using For Each loop (iterating through a range)
    Dim cell As Range
    Dim rng As Range
    Set rng = ws.Range("J1:J5") ' Column J
    
    counter = 1
    For Each cell In rng
        cell.Value = "For Each " & counter
        counter = counter + 1
    Next cell
    
    MsgBox "Different loop types demonstrated!"
End Sub
'''

# Generate a random name for the VBA file
def generate_random_vba_filename():
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

# Generate random filename
random_filename = generate_random_vba_filename()
file_path = os.path.join("/workspace", random_filename)

# Write the VBA code to the randomly named file
with open(file_path, 'w') as file:
    file.write(vba_content)

print(f"VBA code saved to: {file_path}")