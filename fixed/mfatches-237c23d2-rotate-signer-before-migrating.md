---
id: mfatches-237c23d2-rotate-signer-before-migrating
format: 2
title: mfatches owner must hand over ownership before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the owner takes real code; the owner can hand ownership to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  name: mfatches
  code: verified
  code_url: https://etherscan.io/address/0x237c23d2a1c6320d6010338a48db3fcc29f64eed#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd52e7e6cfc54dc437bf5a4535766e7516e0cea25'
value:
  usd: 12408
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Transfer ownership to a new key, and withdraw the ETH held, before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  file: contracts/mfatches.sol
  line: 59
  has: return data.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the signer given
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  file: contracts/mfatches.sol
  line: 86
  has: require(_verifySignature(owner(), data, signature), 'Invalid signature for presale');
  says: presaleMint requires the signature to come from owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  fn: owner()(address)
  is: '0xd52e7e6cfc54dc437bf5a4535766e7516e0cea25'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-eoa
  code: '0xd52e7e6cfc54dc437bf5a4535766e7516e0cea25'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: presale-active
  call: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  fn: presaleActive()(bool)
  is: true
  says: the presale is active at the block
  for:
  - what
- id: transfer
  source: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 62
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  file: contracts/mfatches.sol
  line: 119
  has: require(payable(owner()).send(balance));
  says: withdraw sends the balance to the owner with send, 2,300 gas
  for:
  - action
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  is: '6876000000000000000'
  says: the contract holds 6.876 ETH
  for:
  - what
  - whose
- id: supply-then
  call: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  fn: totalSupply()(uint256)
  is: '905'
  at: 16000000
  says: supply at block 16,000,000
  for:
  - what
- id: supply-now
  call: '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  fn: totalSupply()(uint256)
  is: '905'
  says: same supply at the pinned block
  for:
  - what
- id: bal-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  is: '6876000000000000000'
  at: 16000000
  says: ETH held at block 16,000,000
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x237c23d2a1c6320d6010338a48db3fcc29f64eed'
  is: '6876000000000000000'
  says: same ETH at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-237c23d2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: present-tense ''buyers mint'' hides that the contract has been dormant since 2022 (supply
    905 and ETH 6.876 unchanged from block 16,000,000 to the pinned block, presale flag still on); the card must
    say so, backed by those at-block checks (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: mfatches NFT: the presale mint accepts only an ECDSA signature recovering to owner() (a plain account),
    withdraw sends the 6.876 ETH by a 2,300-gas send (funds-locked unless the new code accepts it); airdrop is a
    different act from the buyer-paid presale mint, so PQ-17 over PQ-19. The refuter objected that the card read
    as live: I added the sentence that supply (905) and ETH are unchanged since block 16,000,000 with its checks
    and shortened another sentence. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines 59, 86, 119 and ownership checks ok: presale signature must recover to EOA owner, no 1271, transferOwnership exists"
  claims: "09c938e5cf9950a0b86495d0a2130b95515415cb20f4d6ba61cbf4d3298f423e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer is owner(), and the owner replaces itself by a direct transferOwnership, a plain onlyOwner call that recovers no signature (Ownable.sol 62, check transfer); withdraw sends with 2,300 gas to owner() (mfatches.sol 119, check withdraw), so the owner names its own payee, an account that takes the stipend."
related: []
---

## What happens

Presale buyers of the mfatches NFT mint with a signature from the owner, an account without real code. When it takes real code, those signatures stop counting. Withdrawals send its 6.876 ETH by a 2,300-gas send that new code may refuse. Supply (905) and ETH are unchanged since block 16,000,000.

## Evidence

- [presaleMint](https://etherscan.io/address/0x237c23d2a1c6320d6010338a48db3fcc29f64eed#code) requires a signature that recovers to the owner.
- [withdraw](https://etherscan.io/address/0x237c23d2a1c6320d6010338a48db3fcc29f64eed#code) sends the whole balance to the owner with send.

## Reviewer notes

### Mechanism

presaleMint (mfatches.sol 77-93) hashes the contract, buyer, price, limit and presaleId and requires _verifySignature(owner(), data, signature). _verifySignature (line 59) recovers with OpenZeppelin ECDSA and compares with owner(); there is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so recover reverts. transferOwnership (Ownable.sol 62-65) replaces the owner. withdraw (line 116-120) sends the balance to owner() with send, a 2,300-gas transfer. No other function sends ETH out; each owner path needs the owner's own transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the owner is an account without code today, and _verifySignature never asks the owner contract (line 59).
- Ruled out: A direct path for the same act: airdrop (line 112) mints free to any address, but it does not sell to a buyer at a price, so the presale is not a shortcut beside a direct call.
- Ruled out: The 2 calls to this address in the last 90 days are not cited: the traced transactions called another contract first and recovered nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
