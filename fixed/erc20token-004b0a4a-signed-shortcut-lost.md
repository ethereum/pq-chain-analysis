---
id: erc20token-004b0a4a-signed-shortcut-lost
format: 2
title: Signed mint stops if CETA's governance account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed minting stops if governance takes real code; the governance key can still mint by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  name: Erc20Token
  code: verified
  code_url: https://etherscan.io/address/0x004b0a4ae06f9d5078fda0cbcd897187499a37c8#code
  copies: 2
  family: 8305a6125525c70f3588443617402c00
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Mint by direct call as a minter, or move governance to a new key, before that account takes real code.
evidence_level: source
checks:
- id: ecr
  source: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  file: Erc20Token.sol
  line: 460
  has: require(_governance == ecrecover(digest, v, r, s), "invalid-permit");
  says: mintDrop accepts the signature only if the recovered address is the stored governance key
  for:
  - evidence-1
  - justification
  - what
- id: gov
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: _governance()(address)
  is: '0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75'
  says: the governance key the signed mint is compared with
  for:
  - evidence-1
  - what
- id: govcode
  code: '0x92ff59b7b2f6b612d85e1edaacf16e3c65676f75'
  is: empty
  says: the governance account has no code at the block, so it is a key holder that can sign today
  for:
  - action
  - evidence-1
  - what
- id: govnonce
  nonce: '0x92ff59b7b2f6b612d85e1edaacf16e3c65676f75'
  min: 65
  says: the governance account has sent transactions, so the key is in use
  for:
  - evidence-3
- id: setgov
  source: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  file: Erc20Token.sol
  line: 314
  has: function setGovernance(address governance)  public  onlyGovernance
  says: only governance can replace governance
  for:
  - action
  - evidence-3
- id: onlygov
  source: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  file: Erc20Token.sol
  lines:
  - 300
  - 303
  has: modifier onlyGovernance { require(msg.sender == _governance, "Sender not governance");
  says: the governance-only modifier requires the caller to be the stored governance address
  for:
  - evidence-3
- id: gov-can
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: setGovernance(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75'
  is: []
  says: the governance account itself can install another key with setGovernance
  for:
  - evidence-3
- id: minter
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: _minters(address)(bool)
  args:
  - '0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75'
  is: true
  says: the governance address holds the minter role at the block
  for:
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  file: Erc20Token.sol
  line: 482
  has: require(_minters[msg.sender], "!minter");
  says: mint creates tokens for a minter by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-direct
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: mint(address,uint256)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000000000000000000
  from: '0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75'
  is: []
  says: the governance key mints by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-stranger
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: mint(address,uint256)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000000000000000000
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '!minter'
  says: an account without the minter role cannot mint, so the direct path belongs to that key
  for:
  - notes
- id: capline
  source: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  file: Erc20Token.sol
  line: 468
  has: require( newMintSupply <= MAX_SUPPLY,"supply is max!");
  says: the signed mint works only while supply stays at or below the cap
  for:
  - what
- id: supply
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: totalSupply()(uint256)
  is: 1800000000000000000000000
  says: total supply at the block
  for:
  - what
- id: cap
  call: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: MAX_SUPPLY()(uint256)
  is: 200000000000000000000000000
  says: the supply cap, far above the supply
  for:
  - what
- id: no-1271-final
  selector: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point (final selector)
  for:
  - what
- id: no-1271-legacy
  selector: '0x004b0a4ae06f9d5078fda0cbcd897187499a37c8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 entry point (legacy selector)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CETA''s mintDrop recovers the signer with ecrecover and requires it to equal the stored governance
    address, and setGovernance is the only function that replaces it, callable by the governance account itself.
    The row moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19) because the governance key
    also holds the minter role and mints the same tokens by a direct call, so only the signed shortcut is lost and
    no key needs rotating: a migration notice, INFORMATIONAL. The stored-signer comparison, the minter role and
    the setter are each backed by a check; the key has no code at the block. The refuter agreed and the filing check
    accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDrop (Erc20Token.sol:460) needs ecrecover to equal the stored _governance, which has no code; that key also holds the minter role, and its direct mint succeeds at the block."
  claims: "e2800bd367e38fd8f87e0aa883cdecbdc3318f39ab7ac9694fd04971127223a7"
related: []
---

## What happens

mintDrop mints new tokens when the recovered signer equals CETA's governance address, an account without code. If governance moves to real code the signature stops counting; its minter role still mints by a direct call. Minting is open now: 1.8 million of the 200 million cap are minted.

## Evidence

- [mintDrop](https://etherscan.io/address/0x004b0a4ae06f9d5078fda0cbcd897187499a37c8#code) requires the recovered signer to equal the governance address, an account with no code at the block.
- [mint](https://etherscan.io/address/0x004b0a4ae06f9d5078fda0cbcd897187499a37c8#code), gated on a minter role the governance key holds, creates tokens by direct call, so nothing is locked.
- [The governance key](https://etherscan.io/address/0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75) has sent 71 transactions, and setGovernance, which only it can call, installs another key first.

## Reviewer notes

### Mechanism

Erc20Token.mintDrop (Erc20Token.sol, lines 444-474) builds an EIP-712 digest over (owner, spender, value, nonce, deadline) with owner fixed to zero, calls ecrecover and requires the answer to equal _governance (line 460), then checks the deadline, a per-governance nonce and the supply cap and mints to spender. _governance is a storage variable at slot 0, written only by setGovernance (lines 314-319) under onlyGovernance (lines 300-303). At the block _governance is 0x92Ff59B7B2F6b612d85e1EdAACf16e3c65676F75, an account with no code and 71 transactions. The same address is a minter (_minters is true), so it mints by calling mint (lines 479-492) directly: the signed path is a shortcut beside a direct one, not a key that has to rotate. The cap is 200,000,000 tokens with 1,800,000 minted. Under EIP-8151 ecrecover answers nothing once that account has real code, so mintDrop stops and mint stays. The permit path (lines 685-686) is the same shape for holders, beside approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key shape: the governance key does not have to rotate, because mint, gated on the minter role it holds at the block, does the same act by a direct call (checks); the row is a signed shortcut lost, not a key that must be replaced.
- Ruled out: the key being dead: the governance address has no code and 71 transactions at the block, so it signs today (checks).
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the deployed code (selector checks).
- Ruled out: the signed path being closed: 1.8 million of the 200 million cap are minted, and a signed mint with a wrong signature reverts at the signature (checks).
- Ruled out: the permit path beside it: holders' permit is another signed shortcut on this contract, beside approve, and needs its own row.
- Ruled out: the second address that runs this code: this card reads this address's own state, its governance key and its supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
