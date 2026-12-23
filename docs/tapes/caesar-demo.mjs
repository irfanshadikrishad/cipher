import { Cipher } from '@irfanshadikrishad/cipher'

// Caesar is for learning, not for protecting real data
const caesar = new Cipher.Caesar(6)

const encrypted = caesar.encrypt('hello, caesar!')
console.log(`Encrypted:  ${encrypted}`)
console.log(`Decrypted:  ${caesar.decrypt(encrypted)}`)
