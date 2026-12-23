---
id: contract-f306463c-rotate-signer-before-migrating
format: 2
title: Ballman NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop only if the signer's account moves to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  code: bytecode
  code_url: https://etherscan.io/address/0xf306463c119dcc6848f3206c2235189ec88b59b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x541d3c1048a6cc523bea661817275c463ade3e2a'
value:
  usd: 272
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the mint signer with setSigner before that key's account moves to real code, or switch the signature
  check off first.
evidence_level: bytecode
checks:
- id: name
  call: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: name()(string)
  is: Ballman
  says: the token's on-chain name is Ballman
  for:
  - what
- id: verify
  bytecode: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  has: 6000600182848787604051600081526020016040526040516121eb949392919061472f565b6020604051602081039080840390855afa15801561220d573d6000803e3d6000fd5b5050506020604051035190508073ffffffffffffffffffffffffffffffffffffffff168873ffffffffffffffffffffffffffffffffffffffff1614
  says: the signature routine calls the ecrecover precompile (address 1) with all gas and compares the recovered
    address with the signer it is given
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  bytecode: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  has: 600860000160009054906101000a900460ff1615610f6857610f2881600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff168461213856
  says: when byte 0 of slot 8 is set, mint passes the signer stored in slot 9 to the signature routine
  for:
  - evidence-1
  - what
- id: setsigner
  bytecode: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  has: 5b611380611c20565b80600960006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner runs the owner check and writes the new signer into slot 9
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner-sel
  selector: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - notes
- id: onlyowner
  bytecode: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  has: 5b611c28611ce9565b73ffffffffffffffffffffffffffffffffffffffff16611c466115ae565b73ffffffffffffffffffffffffffffffffffffffff1614611c9c57
  says: the owner check compares the caller with the owner and reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: flagset
  bytecode: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  has: 5b610e41611c20565b80600860000160006101000a81548160ff0219169083151502179055
  says: an owner-only function writes byte 0 of slot 8, the signature requirement
  for:
  - action
  - what
- id: flags
  storage: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000010101'
  says: signatures are required and the sale is on
  for:
  - what
- id: signer
  call: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: signer()(address)
  is: '0xA366521746d6d8167d1B9C5644a380f67d732344'
  says: the stored signer key
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xa366521746d6d8167d1b9c5644a380f67d732344'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: owner
  call: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: owner()(address)
  is: '0x541d3C1048A6Cc523Bea661817275C463ADe3e2A'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x541d3c1048a6cc523bea661817275c463ade3e2a'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x541d3c1048a6cc523bea661817275c463ade3e2a'
  min: 275
  says: the owner has sent 275 transactions
  for:
  - evidence-2
- id: withdraw
  call: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: withdraw(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw what the contract holds
  for:
  - whose
- id: no1271
  selector: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
- id: tier1-cap
  storage: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  slot: '0x169f97de0d9a84d840042b17d3c6b9638b3d6fd9024c9eb0c7a306a17b49f88f'
  is: '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: tier 1 supply cap is 1,000,000
  for:
  - notes
- id: tier1-minted
  storage: '0xf306463c119dcc6848f3206c2235189ec88b59b4'
  slot: '0xa7c5ba7114a813b50159add3a36832908dc83db71d0b9a24c2ad0f83be958207'
  is: '0x0000000000000000000000000000000000000000000000000000000000000374'
  says: 884 tokens of tier 1 are minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f306463c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The unverified Ballman NFT mints only on a signature from one stored signer while signatures
    are on; the owner (a live key) can replace it with setSigner or switch signatures off: INFORMATIONAL under PQ-17
    (was LOW). Bytecode, so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show mint compares an ecrecover result with the slot-9 signer, which owner-only setSigner replaces; slot 8 = 0x010101, signer and owner have no code, no ERC-1271."
  claims: "c51ff7c56e5d82bc48d8d0fce9f4f8397faeaa96e3662e35531994991bbd06e5"
related: []
---

## What happens

The Ballman NFT mints only with a message signed by one stored signer key, recovered with ECDSA; the sale is on and signatures are required. If that signer's account takes real code, signed mints fail until the owner replaces the key or switches signatures off. An EIP-7702 delegation keeps working.

## Evidence

- The [mint check](https://etherscan.io/address/0xf306463c119dcc6848f3206c2235189ec88b59b4#code) recovers the signer with ECDSA and compares it with the stored key, which the owner-only setSigner replaces.
- The [signer key](https://etherscan.io/address/0xa366521746d6d8167d1b9c5644a380f67d732344) has no code; the owner is a plain account with 275 transactions sent.

## Reviewer notes

### Mechanism

mint(uint256,uint256,uint256,bytes) (selector 0x4a9eee69, body at 0x0eb7) hashes its first and third arguments with msg.sender. When byte 0 of slot 8 is set, it calls the routine at 0x2138 with the signer from slot 9: that routine requires a 65-byte signature, prefixes the hash with the Ethereum signed-message header, calls the ecrecover precompile (address 1) with all gas and returns whether the result equals the stored signer; a mismatch reverts with Unauthorized. Byte 1 of slot 8 is the sale switch. Then come the per-wallet allowance from the signed message, price, per-tier supply cap and per-wallet cap, and _mint. setSigner(address) (0x6c19e783, body 0x1378) runs the onlyOwner check at 0x1c20 (caller equals slot 6) and writes slot 9. Selector 0x2484d9de (body 0x0e39) is owner-only and writes byte 0 of slot 8, so the owner can turn the signature requirement off. Slot 8 reads 0x010101: signatures required and sale on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the code has no isValidSignature selector, and the only STATICCALL is the one to the precompile at 0x21fc.
- Ruled out: a closed path: the sale switch is on; tier 1 has price 0, a cap of 1,000,000 and 884 minted, a per-wallet cap of 50.
- Ruled out: a proxy: the code has no delegatecall and the tool reads it as not upgradeable; the owner is a live account, not zero.
- Ruled out: a second way to mint without the signer: the owner can switch the check off (selector 0x2484d9de); the card says so.
- Ruled out: a break with nobody migrating: the precompile gets all remaining gas, no fixed amount. Recoveries were last seen at block 19,836,984 and none in the latest traced calls, all of the same recovered signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
