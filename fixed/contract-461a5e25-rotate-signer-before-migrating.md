---
id: contract-461a5e25-rotate-signer-before-migrating
format: 2
title: Membership NFT's signed mint fails if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  code: bytecode
  code_url: https://etherscan.io/address/0x461a5e25b41395e15ac80a523e7edf763c908982#code
  proxy_of: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xded0a7611f326256df21e1f73a2dee4ac3733d8d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: implslot
  storage: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002374753484f8cd72246f086b58244bf4c2aaca9e'
  says: the proxy runs the code at 0x2374...aca9e
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 61010154909150611deb90829087906001600160a01b0316612b4356
  says: the signed mint loads the signer from slot 0x101 and passes it to the recover-and-compare routine
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the routine adds the Ethereum Signed Message prefix before recovering
  for:
  - evidence-1
- id: signer
  storage: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  slot: '0x101'
  is: '0x00000000000000000000050139096b6ea5cf801cb7c34b810bac83340201ef8d'
  says: the stored signer is 0x39096b6ea5cf801cb7c34b810bac83340201ef8d
  for:
  - what
- id: signercode
  code: '0x39096b6ea5cf801cb7c34b810bac83340201ef8d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 5b60c9546001600160a01b03163314611b075760405162461bcd60e51b8152600401610b54906147c7565b6101018054
  says: setSigner requires the caller to be the owner in slot 0xc9 and then writes slot 0x101
  for:
  - action
  - evidence-1
  - justification
- id: setsel
  selector: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  fn: setSigner(address)
  says: setSigner(address) is in the code
  for:
  - notes
- id: owner
  call: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  fn: owner()(address)
  is: '0x3aCA7b40Ad58d13Fb5F5d6420aAE0595012E7833'
  says: the owner who can call setSigner and set the cap
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x3aca7b40ad58d13fb5f5d6420aae0595012e7833'
  is: 1138
  says: 'the owner account is live: it has sent 1,138 transactions'
  for:
  - action
  - justification
- id: cap
  storage: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  slot: '0x625c0b7dc24ac988da13955a3f243a376e1ba896da3837018651f9fe0f627862'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signed-mint cap for 'private' (mapping at slot 0x103) is 0
  for:
  - evidence-2
  - what
- id: minted
  storage: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  slot: '0x80c5faaa01ffad8081e00533b60da55cf3b907dbda8cbc749c81a9c631e764ae'
  is: '0x0000000000000000000000000000000000000000000000000000000000000038'
  says: 56 signed mints for 'private' (mapping at slot 0x104) have been made
  for:
  - evidence-2
  - what
- id: mintedcall
  call: '0x461a5e25b41395e15ac80a523e7edf763c908982'
  fn: getMintedCount(string)(uint256)
  args:
  - private
  is: 56
  says: the contract reports 56 signed mints
  for:
  - evidence-2
  - what
- id: capcmp
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 10612c4f5760405162461bcd60e51b815260206004820152601e60248201527f6d696e7461626c6520636f756e7420697320696e73756666696369656e74
  says: a mint reverts with 'mintable count is insufficient' unless minted is below the cap
  for:
  - evidence-2
  - what
- id: capset
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 5b60c9546001600160a01b031633146117665760405162461bcd60e51b8152600401610b54906147c7565b610103
  says: 0x4b363385 requires the owner and writes the cap mapping at slot 0x103
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271oz
  bytecode: '0x2374753484f8cd72246f086b58244bf4c2aaca9e'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-461a5e25, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Membership NFT proxy (implementation 0x23747534, unverified, judged from bytecode): both signed
    mints compare the ECDSA signer with one stored key. INFORMATIONAL PQ-17 migration notice. Both mint the ''private''
    type, whose cap is 0 with 56 minted, so the path is shut; the live owner can raise the cap and replace the signer
    with setSigner. Candidate: who holds the signer key is open. Author, refuter and card check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show the recover against slot 0x101, owner-only setSigner and cap setter; both signed mints call the 'private' counter check (cap 0, 56 minted), so the card rightly calls it dormant"
  claims: "10124fc2aed1ccc362e1e472c03b108ff03b0e952c9e0470d5ba38735482b9d2"
related: []
---

## What happens

This membership NFT mints to a buyer who brings a signature of one stored signer key. Signed mints are shut at this block (cap 0, 56 minted); the owner can raise the cap. If the signer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x2374753484f8cd72246f086b58244bf4c2aaca9e#code) recovers the mint signature and compares it with the signer that the owner-only setSigner stores.
- The [proxy](https://etherscan.io/address/0x461a5e25b41395e15ac80a523e7edf763c908982#code) holds a signed-mint cap of 0 against 56 minted, so signed mints revert until the owner raises it.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x2374...aca9e (EIP-1967 slot). Two payable signed mints, selectors 0x1feae0ca and 0x84ca059f, hash their arguments with the caller, add the Ethereum Signed Message prefix, recover with the ecrecover precompile (the only STATICCALL in the code) and require the result to equal the low 160 bits of slot 0x101 (signer 0x39096b6e...ef8d, an account with no code and nonce 0), else 'invalid signature'. Each mint then calls a counter check for the key 'private': minted (mapping at slot 0x104) must be below the cap (mapping at slot 0x103), else 'mintable count is insufficient'. At the block the cap is 0 and 56 were minted, so signed mints revert today. 0x4b363385(string,uint256) sets the cap and setSigner (0x6c19e783) sets slot 0x101; both require the caller to be the owner in slot 0xc9 (0x3aca...7833, an account with no code that has sent 1,138 transactions). The proxy's admin is a ProxyAdmin contract, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no 0x1626ba7e, no 0x0b135d3f and no 0x20c13b0b.
- Ruled out: a closed-for-good path: the signed-mint cap is 0 now, but the live owner can raise it with 0x4b363385, so the path can reopen.
- Ruled out: a direct path: mintPublic(uint8) mints without a signature, but at a price of 1e39 wei (getPrice) behind setPublicMintable; it is not an equal path today.
- Ruled out: unused implementation: the row is the proxy itself, initialized with its own owner and 380 tokens; the implementation 0x2374... was settled as not affected on its own.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all gas (GAS opcode), so nothing breaks under the change by itself.

### Questions

- Who holds the signer key 0x39096b6ea5cf801cb7c34b810bac83340201ef8d (it has never sent a transaction): the team's mint server or another party?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
