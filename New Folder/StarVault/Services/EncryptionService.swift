//
//  EncryptionService.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation
import CryptoKit

class EncryptionService {

static let shared = EncryptionService()

func encrypt(
text: String,
key: SymmetricKey
) throws -> String {

let data = Data(text.utf8)

let sealedBox =
try AES.GCM.seal(data, using: key)

return sealedBox.combined!.base64EncodedString()
}

func decrypt(
cipherText: String,
key: SymmetricKey
) throws -> String {

let data = Data(
base64Encoded: cipherText
)!

let sealedBox =
try AES.GCM.SealedBox(combined: data)

let decrypted =
try AES.GCM.open(sealedBox, using: key)

return String(
data: decrypted,
encoding: .utf8
) ?? ""
}
}
