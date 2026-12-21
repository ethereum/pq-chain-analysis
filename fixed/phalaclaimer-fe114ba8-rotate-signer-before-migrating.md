---
id: phalaclaimer-fe114ba8-rotate-signer-before-migrating
format: 2
title: Phala claim signer must be replaced before the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  name: PhalaClaimer
  project: phala
  code: verified
  code_url: https://etherscan.io/address/0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda#code
  proxy_of: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42b9c17de28a81e16597d96c7b7c6c0ae6c755be'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code; the owner can do it at any
  time.
evidence_level: executed
checks:
- id: claim-verify
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/PhalaClaimer.sol
  line: 211
  has: require(_verify(message, signature, _signer), InvalidSignature());
  says: the claim is refused unless the signature recovers to the stored signer
  for:
  - evidence-1
  - what
- id: verify-ecdsa
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/KhalaClaimer.sol
  lines:
  - 60
  - 62
  has: return message.toEthSignedMessageHash().recover(signature) == signer;
  says: the whole check is one ECDSA recovery compared with the stored signer; nothing asks that account
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector either
  for:
  - evidence-1
- id: setter
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/KhalaClaimer.sol
  lines:
  - 42
  - 45
  has: function setSigner(address signer) public onlyOwner {
  says: setSigner writes the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  fn: owner()(address)
  is: '0x42b9c17de28a81e16597d96c7b7c6c0ae6c755be'
  says: the owner that can replace the signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x42b9c17de28a81e16597d96c7b7c6c0ae6c755be'
  is: empty
  says: the owner is an account without code, not a contract that could be unable to sign
  for:
  - action
- id: owner-nonce
  nonce: '0x42b9c17de28a81e16597d96c7b7c6c0ae6c755be'
  min: 1
  says: the owner has sent transactions, so it can still act
  for:
  - action
- id: setter-owner
  call: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x42b9c17de28a81e16597d96c7b7c6c0ae6c755be'
  is: 0x
  says: the owner's call to setSigner succeeds at the block
  for:
  - action
  - evidence-2
- id: setter-other
  call: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: signer-slot
  storage: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  slot: '0x2'
  is: '0x000000000000000000000001cf8d922e6caca79717871f7c34421d74eb132f6e'
  says: slot 2 holds the signer 0xcf8d…2f6e with the deposit flag set beside it
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xcf8d922e6caca79717871f7c34421d74eb132f6e'
  is: empty
  says: 'the signer is an account without code: an ECDSA key controls it'
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xcf8d922e6caca79717871f7c34421d74eb132f6e'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: signer-proof
  call: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  fn: claim(address,uint256,uint256,address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000001'
  - '0xb19a2bf3e0891129856cf31172755fba617a6639ee88b3cb8637814a43811f99512144af4d8f9191a7ae2a626ce0469f424fc141deb3408fb1c6643331e30b6d1c'
  reverts_with: '0xab51bca6'
  override:
    '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000122676694126c97e6322b6569bba17aa88e28305d'
  says: with slot 2 set to a key we hold, the same claim passes the signature check and stops at the no-assets guard
  for:
  - evidence-1
  - what
- id: claim-refused
  call: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  fn: claim(address,uint256,uint256,address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000001'
  - '0xb19a2bf3e0891129856cf31172755fba617a6639ee88b3cb8637814a43811f99512144af4d8f9191a7ae2a626ce0469f424fc141deb3408fb1c6643331e30b6d1c'
  reverts_with: '0x8baa579f'
  says: without that key in slot 2 the same claim is refused as an invalid signature
  for:
  - evidence-1
  - what
- id: slot0-asset
  storage: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  slot: '0x0'
  is: '0x6c5ba91642f10282b576d91922ae6448c9d52f4e'
  says: slot 0 holds the PHA token
  for:
  - notes
- id: slot1-vault
  storage: '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  slot: '0x1'
  is: '0x21d6ec8fc14caacc55afa23cba66798dab3a0ec0'
  says: slot 1 holds the vPHA vault
  for:
  - notes
- id: pha
  call: '0x6c5ba91642f10282b576d91922ae6448c9d52f4e'
  fn: symbol()(string)
  is: PHA
  says: the token in slot 0 is PHA
  for:
  - notes
- id: vpha
  call: '0x21d6ec8fc14caacc55afa23cba66798dab3a0ec0'
  fn: symbol()(string)
  is: vPHA
  says: the token in slot 1 is vPHA
  for:
  - notes
- id: vault-asset
  call: '0x21d6ec8fc14caacc55afa23cba66798dab3a0ec0'
  fn: asset()(address)
  is: '0x6c5ba91642f10282b576d91922ae6448c9d52f4e'
  says: the vPHA vault's underlying token is PHA
  for:
  - notes
- id: vault-balance
  call: '0x21d6ec8fc14caacc55afa23cba66798dab3a0ec0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  is: 81523983037
  says: the contract holds 81,523,983,037 wei of vPHA (0.0000000815 vPHA) at the block
  for:
  - notes
- id: pha-balance
  call: '0x6c5ba91642f10282b576d91922ae6448c9d52f4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe114ba8b9ce48bc2ba58c1def2b65d4a176513c'
  is: 0
  says: the contract's PHA balance is zero at the block
  for:
  - notes
- id: adminclaim
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/PhalaClaimer.sol
  lines:
  - 183
  - 191
  has: public onlyOwner {
  says: adminClaim pays a claim without a signature, and only the owner can call it
  for:
  - evidence-2
  - what
  - whose
- id: deposit
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/KhalaClaimer.sol
  line: 47
  has: function deposit(uint256 free, uint256 staked) public onlyOwner {
  says: only the owner deposits the assets the claims pay out
  for:
  - what
  - whose
- id: claim-pays
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/PhalaClaimer.sol
  lines:
  - 140
  - 146
  has: _asset.safeTransfer(l1Receiver, free);
  says: a claim marks the user claimed and pays the receiver named for it
  for:
  - notes
- id: ecrecover
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile directly with no gas limit of its own
  for:
  - notes
- id: prefix
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/PhalaClaimer.sol
  line: 209
  has: string memory prefix = "Claim Phala Asset";
  says: the contract names the asset it claims a Phala asset
  for:
  - project
- id: project-name
  source: '0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda'
  file: src/PhalaClaimer.sol
  line: 45
  has: contract PhalaClaimer is KhalaClaimer {
  says: the verified contract names itself PhalaClaimer
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe114ba8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / value-whose: the card says the contract holds 81.52 vPHA, but vPHA has 18 decimals and
    its balance 81,523,983,037 wei is 0.0000000815 vPHA (107,947,468,238 wei of PHA in assets); the figure is 1e9
    too large and the card should say it holds dust, or drop the amount. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhalaClaimer proxy 0xfe114ba8 (163-byte EIP-1967 proxy; verified 6,641-byte implementation 0x44aadf7d):
    claim hashes an off-chain message and requires ECDSA recovery to the stored signer in slot 2 (0xcf8d922e, no
    code, nonce 0); setSigner is onlyOwner and the owner 0x42b9c17d is a live EOA. The claim path is live: the signer
    is set, the deposit flag is on, and adminClaim lets the owner pay claims directly. PQ-17 INFORMATIONAL confirmed:
    replace the signer before its account takes real code. Correction after the refuter: the pool holds 81,523,983,037
    wei of vPHA (0.0000000815 at 18 decimals) and no PHA, not 81.52 vPHA; the wrong figure is fixed in the notes
    and the check. Project phala backed by the verified name and Phala''s docs naming the two token addresses; the
    docs name a different claim contract, which the lead should weigh. Refuter''s other parts held.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA and compares the stored signer; setSigner is owner-only on a live EOA; the signer is set and adminClaim can pay, so the path is live."
  claims: "342ddab7ea4641c86594827feed2f834700fee58f6515e3c2ff489debeb3316d"
- who: "skylenet:T-01a265ec-d446-77f7-b7e3-98c34460a671, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA and compares the stored signer; setSigner is owner-only on a live EOA; the verified contract names itself PhalaClaimer, backing project phala."
  claims: "86b269ee91e8f39c6c396b3f4a4f794ddf14869edf9d505f23d858777f0ebb06"
related: []
---

## What happens

A user's claim needs an ECDSA signature from the one signer key the contract stores. If that account takes real code, its signatures stop verifying until a new signer is set; an EIP-7702 delegation keeps working. The claim path is live: the signer is set and the owner can pay claims directly.

## Evidence

- [claim](https://etherscan.io/address/0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda#code) recovers the signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x44aadf7d16c96e34d2ba0b4d15eebd4792107bda#code) replaces the signer, and only the owner can call it; the owner can also pay a claim directly with adminClaim.
- The signer at the block is [0xcf8d…2f6e](https://etherscan.io/address/0xcf8d922e6caca79717871f7c34421d74eb132f6e), an account without code.

## Reviewer notes

### Mechanism

claim (src/PhalaClaimer.sol, lines 202-214) hashes keccak256(abi.encode("Claim Phala Asset", user, free, staked, receiver)) and requires _verify(message, signature, _signer) on line 211. _verify (src/KhalaClaimer.sol, lines 60-62) is message.toEthSignedMessageHash().recover(signature) == signer: OpenZeppelin ECDSA, no ERC-1271 branch and no call to the signer. _signer is slot 2 of the proxy, packed with the _deposited bool; setSigner (lines 42-45) writes it and is onlyOwner. The owner is 0x42b9…55BE, an account without code and with 45 transactions at the block, so the key can be replaced. At the block the signer is 0xcf8d…2f6e, an account without code that has never sent a transaction, and _deposited is true. Under EIP-8151 the recovery returns no address for an account with real code, so that signer's signatures are refused; a 7702 delegation still recovers. adminClaim (src/PhalaClaimer.sol, lines 183-191) lets the owner pay a claim without a signature, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify is a single ECDSA comparison with no branch, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a different key: with slot 2 overridden to a key we hold, the same claim passes the signature check and stops at the no-assets guard; without the override it reverts InvalidSignature.
- Ruled out: the path closed or the key unset: _deposited is true, the signer is set and non-zero, and the claim reached the guard after the deposit check in the overridden call.
- Ruled out: a fixed gas amount: the recovery calls ecrecover directly with no gas limit of its own, so nothing here fails for everyone at activation.
- Ruled out: the implementation address 0x44aadf7d: this card is about the proxy in use, whose own storage holds the signer, the owner, the deposit flag and the bridge configuration.
- Ruled out: whose money: the owner alone deposits (deposit is onlyOwner) and can direct any claim to a receiver it names with adminClaim, so the card says the money is the operator's.
- Ruled out: the contract is not empty: it holds 81,523,983,037 wei of vPHA (0.0000000815 vPHA, 18 decimals) and no PHA at the block, so the signed claim path is live, not drained.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
