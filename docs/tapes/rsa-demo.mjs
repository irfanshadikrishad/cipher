import { Cipher } from '@irfanshadikrishad/cipher'

const rsa = await Cipher.RSA.generate(2048)
const plaintext = 'hello, rsa!'

const encrypted = await rsa.encrypt(plaintext)
const decrypted = await rsa.decrypt(encrypted)

console.log(`Plaintext:  ${plaintext}`)
console.log(
  `Encrypted:  ${encrypted.slice(0, 48)}... (${encrypted.length} hex chars)`
)
console.log(`Decrypted:  ${decrypted}`)
