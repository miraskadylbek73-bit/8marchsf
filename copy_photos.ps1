$ErrorActionPreference = "Stop"

$projectRoot = Get-Location
$dst = Join-Path $projectRoot "assets\photos"
New-Item -ItemType Directory -Force -Path $dst | Out-Null

$src = @(
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112824-2821d876-d0c1-4091-bf29-2a2b6cb85cca.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112843-dca6548a-18a7-4ea3-b4bc-45268352c5d0.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112654-f3d7b09f-85c1-4bd6-b273-166b39811c9d.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112835-b509920b-e8be-40fb-ba72-677aad5cd07a.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112751-c6733a88-f4a5-46a8-b984-d38f89eb943f.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112743-d8764b48-87cf-473f-a7a8-9d97efbd4919.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112805-4a905130-3d5a-48f1-87bd-b99995121b81.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_112813-b33757be-ad70-45ac-afeb-82a490db3784.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_WIN_20260213_11_39_45_Pro-d19deb67-21f7-4976-bd07-452de78f696a.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_114224-ae12fcd3-e275-4fb6-a241-103b94e9c67f.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_114232-f5979bf3-b443-4b9a-81ee-8dc8bf508e8a.png",
  "C:\Users\admin\.cursor\projects\c-Users-admin-Desktop-8march-magic\assets\c__Users_admin_AppData_Roaming_Cursor_User_workspaceStorage_6e2dd68ea9e48fcb364807021fe032e0_images_______________2026-03-06_114240-5c4ac6f0-e06b-4140-b61f-7f2695f32c88.png"
)

for ($i = 0; $i -lt $src.Count; $i++) {
  $name = ("photo_{0:00}.png" -f ($i + 1))
  Copy-Item -Force -Path $src[$i] -Destination (Join-Path $dst $name)
}

Write-Host "Copied $($src.Count) photos to $dst"

