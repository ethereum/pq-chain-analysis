---
id: scholarz-dd67892e-rotate-signer-before-migrating
format: 2
title: Sold-out Scholarz mint trusts one signer key that the owner can replace
status: confirmed
severity: INFORMATIONAL
justification: The mint is sold out; if an upgrade reopens it, a signer with real code stops counting until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd67892e722be69909d7c285db572852d5f8897c'
  name: Scholarz
  label: Scholarz
  code: verified
  code_url: https://etherscan.io/address/0xda0a33ea99891822627a1389483fd4772c5bff73#code
  proxy_of: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2f6633bb569ae54565c578a2bfa3e14b0270de28'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSignerAddress before moving the signer's account to real code, if the mint
  is ever reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  file: /contracts/Scholarz.sol
  line: 138
  has: recover(signature) == _signer
  says: mintWithExp recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: cap
  source: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  file: /contracts/Scholarz.sol
  line: 135
  has: require(totalSupply() + amount <= MAX_GENESIS_AMOUNT
  says: the signed mint cannot take the supply above the constant 2,500
  for:
  - evidence-1
  - what
- id: supply
  call: '0xdd67892e722be69909d7c285db572852d5f8897c'
  fn: totalSupply()(uint256)
  is: 2500
  says: all 2,500 tokens are minted at the block
  for:
  - what
- id: full
  call: '0xdd67892e722be69909d7c285db572852d5f8897c'
  data: '0xe48a3f81000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Purchase exceeds total genesis.
  says: a signed mint of one token reverts on the supply cap before the signature is checked
  for:
  - justification
  - what
- id: signer
  storage: '0xdd67892e722be69909d7c285db572852d5f8897c'
  slot: '0x595a'
  is: '0x000000000000000000000000bc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  says: the stored signer is 0xbc9eebf4
  for:
  - what
- id: setter
  source: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  file: /contracts/Scholarz.sol
  lines:
  - 55
  - 57
  has: function setSignerAddress(address adr) public onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdd67892e722be69909d7c285db572852d5f8897c'
  fn: owner()(address)
  is: '0x7A2708B9cb7951ddC8f7b800a2a22D035Cc391ae'
  says: the owner is 0x7a2708b9
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: admin
  storage: '0xdd67892e722be69909d7c285db572852d5f8897c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002f6633bb569ae54565c578a2bfa3e14b0270de28'
  says: the proxy's admin is the ProxyAdmin 0x2f6633bb
  for:
  - what
- id: adminowner
  call: '0x2f6633bb569ae54565c578a2bfa3e14b0270de28'
  fn: owner()(address)
  is: '0x7A2708B9cb7951ddC8f7b800a2a22D035Cc391ae'
  says: the ProxyAdmin, which can upgrade the proxy, is owned by the same live account
  for:
  - what
- id: no1271
  bytecode: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271oz
  bytecode: '0xda0a33ea99891822627a1389483fd4772c5bff73'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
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
- who: r-dd67892e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Scholarz proxy (EIP-1967, implementation 0xda0a33ea): mintWithExp accepts only an ECDSA signature
    from the stored signer. INFORMATIONAL PQ-17 migration notice: it fails only if that key moves its account to
    real code. Supply is at the fixed cap of 2,500 at the block, so the signed mint is dormant; the live owner,
    also the ProxyAdmin, can reopen it by upgrade and can replace the signer with setSignerAddress first. Author,
    refuter and card check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithExp (Scholarz.sol:132-144) recovers against _signer, which setSigner (55-57) replaces; supply 2500 = cap, so the path is dormant, reopenable only by upgrade, as stated"
  claims: "63d22aeb51fbbcbf7013ae7ed9dd14accfce3a6a6d5de36cca98b91b49d31dcd"
related: []
---

## What happens

Scholarz mints NFTs to buyers who bring a signature from one stored signer key. All 2,500 tokens are minted, so the signed mint mints nothing today; only an upgrade by the proxy admin could reopen it. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithExp](https://etherscan.io/address/0xda0a33ea99891822627a1389483fd4772c5bff73#code) requires the recovered address to equal the stored signer, and the supply to stay within 2,500.
- [setSignerAddress](https://etherscan.io/address/0xda0a33ea99891822627a1389483fd4772c5bff73#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

The proxy runs Scholarz at 0xda0a33ea. mintWithExp (Scholarz.sol, lines 132-144) requires publicSaleActive (true at the block), msg.sender == tx.origin, totalSupply() + amount <= MAX_GENESIS_AMOUNT (a constant, 2,500), an unused key, an unexpired timestamp, and an ECDSA recovery of the signed message equal to _signer (storage slot 22874: 0xbc9eebf4, no code, nonce 0). totalSupply() returns lastTokenId (line 212), which is 2,500 at the block and is written only in _mintScholarz (line 116), which only raises it; there is no burn. So any amount above zero reverts with 'Purchase exceeds total genesis.', and amount zero mints nothing. setSignerAddress (lines 55-57) is onlyOwner; the owner is 0x7a2708b9, an account without code that has sent 1,344 transactions. The proxy's admin is a ProxyAdmin (0x2f6633bb) owned by the same account, which can upgrade the code and so reopen minting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the path closed for good: the cap is a constant and lastTokenId only rises, but the proxy is upgradeable by a ProxyAdmin whose owner is a live account, so an upgrade can reopen it; the card states the mint is sold out.
- Ruled out: an ERC-1271 path for a signer with code: the implementation code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: the implementation 0xda0a33ea itself: this proxy is the address in use that runs it.
- Ruled out: a pause: paused() is false at the block, but the cap stops the mint anyway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
