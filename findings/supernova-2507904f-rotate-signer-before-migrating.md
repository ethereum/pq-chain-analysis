---
id: supernova-2507904f-rotate-signer-before-migrating
format: 2
title: Supernova mints stop if the mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  name: SuperNova
  project: anime-metaverse
  code: verified
  code_url: https://etherscan.io/address/0x2507904f66a0f169d5cc9119986481e8001e7cff#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce0d48718f195aa0ee14121ed40ae52f0ea55159'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer with updateSigner before the signing key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  file: contracts/Supernova.sol
  line: 121
  has: return signer == data.toEthSignedMessageHash().recover(signature);
  says: the address recovered with ECDSA must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: public-guard
  source: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  file: contracts/Supernova.sol
  lines:
  - 69
  - 74
  has: require(publicMinting, "Public minting is not enabled.");
  says: mintSupernova needs public minting on, a valid signature, and burns Soulmates through BurntSouls.resurect
  for:
  - what
- id: public-on
  call: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  fn: publicMinting()(bool)
  is: true
  says: public minting is on at the block
  for:
  - what
- id: signer-slot
  storage: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  slot: '0xa'
  is: '0x000000000000000000000022f26b51dca5df18549dc7e8c140153e6eb6198001'
  says: slot 10 holds publicMinting (true) and the signer 0x22f26b51dca5df18549dc7e8c140153e6eb61980
  for:
  - what
- id: signer-code
  code: '0x22f26b51dca5df18549dc7e8c140153e6eb61980'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: resurect
  call: '0x468efea9113f417b536376208d0bc392baa049f8'
  from: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  data: '0xb85883f00000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000a'
  is: 0x
  says: BurntSouls accepts resurect from this contract at the block
  for:
  - what
- id: setter
  source: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  file: contracts/Supernova.sol
  lines:
  - 163
  - 166
  has: function updateSigner(address _signer) external onlyOwner {
  says: the owner can set a new non-zero signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  fn: owner()(address)
  is: '0xce0d48718f195aa0ee14121ed40ae52f0ea55159'
  says: the owner that can replace the signer
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xce0d48718f195aa0ee14121ed40ae52f0ea55159'
  is: 32
  says: the owner is an account that has sent 32 transactions, so it can act
  for:
  - action
  - justification
- id: withdraw
  source: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  file: contracts/Supernova.sol
  lines:
  - 191
  - 192
  has: 'payable(msg.sender).call{value: address(this).balance}'
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: mint-tx
  tx: '0x7e26b5606f95f07ca2df540c124cf6a5d279d4f4c94779c61416a9925c5cf911'
  to: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  ok: true
  says: a successful mintSupernova call to this contract
  for:
  - evidence-2
- id: team
  source: '0x2507904f66a0f169d5cc9119986481e8001e7cff'
  file: contracts/Supernova.sol
  line: 7
  has: Anime Metaverse SUPERNOVA
  says: the verified source names Anime Metaverse
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2507904f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Supernova burn-to-mint needs the stored signer''s approval; live; owner
    can updateSigner; whose operator; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Supernova mints stop if the mint signer's account moves to real code: all 13 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers th"
  claims: "e66f07bbae9f6b47a35d978ec5c6cb0d283852d64c1a955893b74fa224f27a1e"
related: []
---

## What happens

Holders burn Soulmates to mint a Supernova when a stored signer key approves the mint with ECDSA; public minting is on. If that key's account takes real code, mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x2507904f66a0f169d5cc9119986481e8001e7cff#code) compares the ECDSA-recovered address with the stored signer; updateSigner (owner only) replaces it.
- A [mint](https://etherscan.io/tx/0x7e26b5606f95f07ca2df540c124cf6a5d279d4f4c94779c61416a9925c5cf911) through this signed path succeeded.

## Reviewer notes

### Mechanism

mintSupernova (lines 63-78) requires publicMinting, 1 to 5 Soulmates token ids and _isValidSignature, which hashes the ids, character and hype and compares the address recovered with OpenZeppelin ECDSA with the private stored signer (line 121). It then burns each Soulmate to 0xdead, calls BurntSouls.resurect and mints one token. teamSupernovaMint (lines 137-152) uses the same check for treasury wallets. updateSigner (lines 163-166, onlyOwner) sets a new non-zero signer. At the block: publicMinting is true; the signer in slot 10 is 0x22f26b51dca5df18549dc7e8c140153e6eb61980, an account without code that has sent no transaction (nonce 0), so presumed live; the owner is an account without code with nonce 32; BurntSouls (0x468efea9113f417b536376208d0bc392baa049f8) names this contract as supernova and accepts resurect from it. The path is live. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and both signed mints fail until the owner calls updateSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second signed path: _isValidSignature (lines 114-122) only compares the recovered address with the signer.
- Ruled out: the relayer named by the old row: mintMale (lines 93-98) checks msg.sender against the relayer or owner, with no signature, so updateRelayer is not a signature key rotation.
- Ruled out: a closed path: publicMinting is true at the block and BurntSouls accepts resurect from this address (eth_call from this address returns without revert; from another address it reverts 'Only Supernova can resurect').
- Ruled out: funds at stake: the contract holds 0 ETH and only the owner can withdraw ETH (lines 191-194).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
