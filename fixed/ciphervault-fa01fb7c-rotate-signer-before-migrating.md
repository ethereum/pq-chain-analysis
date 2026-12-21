---
id: ciphervault-fa01fb7c-rotate-signer-before-migrating
format: 2
title: Zama Cats allowlist vouchers would fail if the voucher key took real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no voucher key is set. A key set later stops counting if its account takes real code, until
  rotated.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  name: CipherVault
  code: verified
  code_url: https://etherscan.io/address/0xfa01fb7cbb01ee69c899bb250282a55f789085a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8ed1220e3fead2c0d897b3597ca30de4c97a707'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 83
impact: liveness
action: Choose a voucher key whose account will not take real code, or replace it with setKeySigner before it does.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  lines:
  - 155
  - 156
  has: rec == keySigner
  says: hasKey recovers the voucher with ECDSA and accepts it only when it equals keySigner
  for:
  - evidence-1
  - justification
  - what
- id: zero-false
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  line: 154
  has: if (keySigner == address(0) || sig.length != 65) return false;
  says: hasKey refuses every voucher while keySigner is unset
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  line: 324
  has: function setKeySigner(address s) external onlyOwner { keySigner = s;
  says: the owner sets or replaces the voucher key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  lines:
  - 193
  - 194
  has: require(keyholderForAll || keyholders[msg.sender] || hasKey(msg.sender, sig), "not keyholders");
  says: the allowlist mint needs the phase active, then admits the forAll switch, the owner's map, or a voucher
  for:
  - evidence-2
  - what
- id: map
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  lines:
  - 325
  - 327
  has: function setKeyholders(address[] calldata who, bool allowed) external onlyOwner {
  says: the owner can switch forAll and list buyers directly, without a voucher
  for:
  - what
- id: unset
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: keySigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no voucher key is set at the block
  for:
  - evidence-1
  - justification
  - what
- id: kh-enabled
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: keyholderEnabled()(bool)
  is: false
  says: the allowlist phase is switched off
  for:
  - evidence-2
  - what
- id: kh-active
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: keyholderActive()(bool)
  is: false
  says: the allowlist mint is not active at the block
  for:
  - what
- id: forall
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: keyholderForAll()(bool)
  is: true
  says: the allowlist is open to every wallet without a voucher
  for:
  - evidence-2
  - what
- id: owner
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: owner()(address)
  is: '0xd8ed1220e3fead2c0d897b3597ca30de4c97a707'
  says: the owner who can set the key and the phase
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xd8ed1220e3fead2c0d897b3597ca30de4c97a707'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xd8ed1220e3fead2c0d897b3597ca30de4c97a707'
  is: 38
  says: the owner has sent 38 transactions, a live key
  for:
  - action
  - justification
  - what
- id: name
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: name()(string)
  is: Zama Cats
  says: the collection's on-chain name
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: own-nft
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  is: 0
  says: the contract holds none of its own NFTs
  for:
  - whose
- id: pay-vault
  source: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  file: src/CipherVault.sol
  line: 213
  has: '(bool ok,) = vault.call{value: cost}("");'
  says: every mint payment goes to the vault in the same call; the contract keeps none
  for:
  - whose
- id: vault
  call: '0xfa01fb7cbb01ee69c899bb250282a55f789085a3'
  fn: vault()(address)
  is: '0xd8ed1220e3fead2c0d897b3597ca30de4c97a707'
  says: the vault that receives mint payments is the owner, so the money is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa01fb7c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zama Cats: the allowlist voucher check hasKey uses ECDSA only, with no ERC-1271 path. Re-rated from
    LOW to INFORMATIONAL PQ-17, confirmed, dormant: keySigner is zero, the allowlist phase is off and keyholderForAll
    is on; the live owner can reopen. Added whose operator under the lead''s new rule: every mint payment goes to
    the vault, which is the owner, in the same call, and the contract holds no ETH. The refuter agreed with the
    card before that addition.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hasKey (CipherVault.sol:153-157) checks ECDSA against owner-set keySigner (324); dormant as stated: keySigner 0, keyholderEnabled false, live EOA owner can reopen"
  claims: "4a440eaa9a5b2c67490036d75a924ea8b053c0b28b5964155a933a2167bf2831"
related: []
---

## What happens

Zama Cats, an NFT mint, can admit allowlist buyers by a voucher signed by one key the owner sets; a key whose account has real code fails, a 7702 delegation does not. Dormant now: no key is set, the allowlist phase is off and open to all wallets; the owner can change each, or list buyers directly.

## Evidence

- [hasKey](https://etherscan.io/address/0xfa01fb7cbb01ee69c899bb250282a55f789085a3#code) recovers the voucher with ECDSA, accepts it only if it matches keySigner, and returns false while keySigner is unset.
- [summonWithKey](https://etherscan.io/address/0xfa01fb7cbb01ee69c899bb250282a55f789085a3#code) needs the allowlist phase on, then admits any wallet while keyholderForAll is on; setKeySigner is owner-only.

## Reviewer notes

### Mechanism

summonWithKey (CipherVault.sol 192-200) requires keyholderActive() (enabled flag and window, lines 143-146), then keyholderForAll, the owner's keyholders map, or hasKey(msg.sender, sig). hasKey (153-157) returns false when keySigner is zero, else recovers an EIP-191 hash of chainid, contract and buyer with OpenZeppelin ECDSA.tryRecover and compares with keySigner. setKeySigner (324), setKeyholderEnabled/setKeyholderPhase/setKeyholderWindow (314-322), setKeyholderForAll (325) and setKeyholders (326-328) are onlyOwner. At the block keySigner is zero, keyholderEnabled false, keyholderForAll true; the owner 0xd8ed...a707 has no code and has sent 38 transactions, so it can reopen the signed path. The public phase (summon) is open and needs no signature; 104 of 888 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a voucher key with code: hasKey uses ECDSA.tryRecover only (line 155).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.
- Ruled out: funds at stake in the contract: mint payments are forwarded to the vault in the same call (lines 212-215); ETH balance and its own ZCAT balance are 0, and the explorer lists no token received. Not stated on the card.
- Ruled out: a replay: the dossier lists none; the latest traced calls recovered nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
