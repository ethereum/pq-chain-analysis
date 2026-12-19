---
id: nervousnft-00fa82ea-rotate-signer-before-migrating
format: 2
title: Rare Ghost Club VIP mints stop if the bouncer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the bouncer account takes real code; the owner can set a new bouncer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  name: NervousNFT
  code: verified
  code_url: https://etherscan.io/address/0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83272cd6fd69f1a628260ddb6379590233ebc949'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Set a new bouncer with setBouncer before the bouncer account takes real code, unless that code answers ERC-1271.
evidence_level: source
checks:
- id: mintvip
  source: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  file: contracts/NervousNFT.sol
  lines:
  - 122
  - 133
  has: SignatureChecker.isValidSignatureNow(
  says: mintVIP checks a signature by bouncer over the caller's address
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 25
  - 33
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: ECDSA is tried first; ERC-1271 is asked only when the recovered address does not match
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  file: contracts/NervousNFT.sol
  lines:
  - 118
  - 120
  has: function setBouncer(address _bouncer) public onlyOwner {
  says: the owner can replace the bouncer
  for:
  - action
  - evidence-1
  - justification
- id: startvip
  source: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  file: contracts/NervousNFT.sol
  lines:
  - 110
  - 112
  has: function startVIPSale() public onlyOwner {
  says: the owner can reopen the VIP sale
  for:
  - what
- id: release
  source: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  lines:
  - 102
  - 113
  has: Address.sendValue(account, payment);
  says: the ETH held is paid out to the payees by their shares
  for:
  - whose
- id: owner
  call: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  fn: owner()(address)
  is: '0x83272cd6fd69f1a628260ddb6379590233ebc949'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x83272cd6fd69f1a628260ddb6379590233ebc949'
  min: 1047
  says: the owner has sent at least 1,047 transactions
  for:
  - action
  - justification
  - what
- id: bouncer
  call: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  fn: bouncer()(address)
  is: '0xe9ff76bfdff74120b7e6d63ccee86242ce898a7a'
  says: the bouncer key at the block
  for:
  - what
- id: bouncer-eoa
  code: '0xe9ff76bfdff74120b7e6d63ccee86242ce898a7a'
  is: empty
  says: the bouncer account has no code at the block
  for:
  - what
- id: vip-paused
  call: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  fn: hasVIPSaleStarted()(bool)
  is: false
  says: the VIP sale is paused at the block
  for:
  - what
- id: sale-paused
  call: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  fn: hasSaleStarted()(bool)
  is: false
  says: the public sale is paused at the block
  for:
  - what
- id: viptx
  tx: '0x951984f597f2616180142534f74be232c3c0818cb57ea36e7f7ff8a16f83c2d4'
  to: '0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68'
  ok: true
  says: a mintVIP call for three tokens succeeded at block 13,502,919
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00fa82ea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, re-rated from the old LOW to INFORMATIONAL. NervousNFT''s mintVIP accepts
    a VIP mint only with the bouncer''s signature, checked by bundled OpenZeppelin 4.x SignatureChecker, which tries
    ECDSA first and asks ERC-1271 only when that fails (lines 25-33): if the bouncer account moves to real code
    that does not answer ERC-1271, VIP mints fail. The live owner can install another key with setBouncer first:
    PQ-17 migration notice. Both sales are paused at the block, but the owner can restart the VIP sale and 5,007
    of 10,000 are minted, so the path is dormant, not closed. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintVIP (NervousNFT.sol:122-133) checks bouncer via SignatureChecker, ECDSA first (25-33); onlyOwner setBouncer (118-120), live owner EOA and bouncer EOA confirm the notice"
  claims: "e1e0f946acb0b2e96c6113c513d440caaed1cbaac4c5702e20948626179252c2"
related: []
---

## What happens

VIP mints need the bouncer's ECDSA signature over the buyer's address; ERC-1271 is asked only if that fails. If the bouncer account takes real code that does not answer ERC-1271, VIP mints fail; an EIP-7702 delegation keeps working. Both sales are paused; the owner can reopen them.

## Evidence

- [mintVIP](https://etherscan.io/address/0x00fa82ea9be4e24ec6d7ed86ef93bfe85b9a3e68#code) checks the bouncer's signature, ECDSA first; the owner replaces the bouncer with setBouncer.
- A [VIP mint](https://etherscan.io/tx/0x951984f597f2616180142534f74be232c3c0818cb57ea36e7f7ff8a16f83c2d4) that the bouncer signed succeeded in 2021.

## Reviewer notes

### Mechanism

mintVIP (NervousNFT.sol lines 122-133) hashes msg.sender, wraps it as an eth_sign message and calls SignatureChecker.isValidSignatureNow(bouncer, hash, signature). The bundled OpenZeppelin 4.x SignatureChecker (lines 25-33) first runs ECDSA.tryRecover and accepts if the recovered address equals bouncer; only otherwise it staticcalls isValidSignature on bouncer and accepts the ERC-1271 magic value. Under EIP-8151 a bouncer whose account has real code recovers nothing, so the path depends on that code answering ERC-1271. setBouncer (lines 118-120) is onlyOwner; the owner is a live EOA (nonce 1047). At block 26,438,999 bouncer is 0xe9ff76bf...8a7a, an account without code that has sent 46 transactions; hasVIPSaleStarted and hasSaleStarted are both false, 5,007 of 10,000 tokens are minted. startVIPSale (onlyOwner) reopens the VIP path. The ETH held goes to the payees by PaymentSplitter.release.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 first (OpenZeppelin 5.1 style): not here; this SignatureChecker tries ECDSA first and asks ERC-1271 only on a mismatch (lines 25-33), so a bouncer code that does not answer ERC-1271 loses the path.
- Ruled out: A rated issue: no fixed gas amount for the recovery (ECDSA.tryRecover uses the ecrecover builtin with all gas) and no signature held by another party and rechecked later; the signature is used in the same call.
- Ruled out: Path closed for good: no; the VIP sale is paused but the owner, a live EOA, can call startVIPSale.
- Ruled out: A direct path for the same act: the public mint needs no signature but is a separate sale with its own flag and no VIP per-address allowance; it is also paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
