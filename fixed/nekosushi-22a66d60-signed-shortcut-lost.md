---
id: nekosushi-22a66d60-signed-shortcut-lost
format: 2
title: NekoSushi permit stops working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve sets the same allowance directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  name: NekoSushi
  code: verified
  code_url: https://etherscan.io/address/0x22a66d605e2ba439290af389ec5b7a1b48650d80#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell NEKO holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: deployed
  code: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  is: contract
  bytes: 5495
  says: the address holds 5,495 bytes of contract code
  for:
  - notes
- id: name
  call: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: name()(string)
  is: Neko Sushi
  says: the contract names itself Neko Sushi
  for:
  - notes
- id: symbol
  call: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: symbol()(string)
  is: NEKO
  says: the token symbol is NEKO
  for:
  - action
  - evidence-2
- id: permit-sel
  selector: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 signature check
  for:
  - what
- id: recover
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  lines:
  - 126
  - 127
  has: ecrecover(_getDigest(keccak256(abi.encode(PERMIT_SIGNATURE_HASH, owner, spender, amount, nonces[owner]++,
    deadline))), v, r, s) == owner,
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  line: 123
  has: 'require(owner != address(0), "ERC20: Owner cannot be 0");'
  says: a zero owner is rejected, so an empty recovery never matches
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  line: 130
  has: allowance[owner][spender] = amount;
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  lines:
  - 100
  - 101
  has: function approve(address spender, uint256 amount) external returns (bool) { allowance[msg.sender][spender]
    = amount;
  says: approve sets the caller's own allowance directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xsushi-const
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  line: 200
  has: // xSUSHI token contract for staking SUSHI
  says: the sushiBar constant is the xSUSHI token
  for:
  - evidence-2
  - what
- id: nyan
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  lines:
  - 215
  - 218
  has: function nyan(address to, uint256 amount) external {
  says: nyan is an external function with no access control
  for:
  - evidence-2
  - what
- id: nyan-mint
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  line: 218
  has: nyanMint(to, shares * multiplier);
  says: nyan mints NEKO to the chosen recipient
  for:
  - evidence-2
  - what
- id: mint-body
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  lines:
  - 247
  - 251
  has: balanceOf[to] += amount; totalSupply += amount;
  says: nyanMint credits NEKO and increases totalSupply
  for:
  - evidence-2
  - what
- id: batch
  source: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  file: nya.sol
  lines:
  - 156
  - 158
  has: address(this).delegatecall(calls[i]);
  says: batch delegatecalls only this contract itself, not another implementation
  for:
  - notes
- id: impl-slot
  storage: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: supply
  call: '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply is 0 at the block
  for:
  - evidence-2
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: sushi-bal
  call: '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  is: '0'
  says: the contract holds 0 SUSHI at the block
  for:
  - notes
- id: xsushi-bal
  call: '0x8798249c2e607446efb7ad49ec89dd1865ff4272'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  is: '0'
  says: the contract holds 0 xSUSHI at the block
  for:
  - notes
- id: bento-bal
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x8798249c2E607446EfB7Ad49eC89dD1865Ff4272'
  - '0x22a66d605e2ba439290af389ec5b7a1b48650d80'
  is: '0'
  says: the contract holds 0 xSUSHI shares in BentoBox at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-22a66d60, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NekoSushi (NEKO) at 0x22a66d605e2ba439290af389ec5b7a1b48650d80: permit recovers the signer with
    ecrecover and requires it to equal the named owner (nya.sol lines 200-251); no ERC-1271 path exists. approve
    sets the caller''s own allowance directly. A holder whose account takes real code loses permit, while an EIP-7702
    delegation keeps working and direct approve still works. The permit ecrecover forwards all remaining gas and
    the row has no replays or 90-day activity. LOW -> INFORMATIONAL PQ-19, liveness. totalSupply is 0 and the contract
    holds no ETH, SUSHI, xSUSHI or BentoBox shares; nyan is external and mints NEKO from deposited xSUSHI. The contract
    is not a proxy. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers via ecrecover and requires equality with the named owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/balances match the node."
  claims: "0159e81c673f619e33a9949e257bbebba1a825323d16cef1c48cb9a6f690aaa7"
related: []
---

## What happens

NekoSushi's permit sets an allowance from an ECDSA signature checked against the owner named in the call. An owner whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve sets it directly. The token has zero supply at the block; anyone can mint through nyan.

## Evidence

- [Verified source](https://etherscan.io/address/0x22a66d605e2ba439290af389ec5b7a1b48650d80#code): permit requires ecrecover to equal the owner, and approve sets the caller's own allowance.
- At the block the [token](https://etherscan.io/address/0x22a66d605e2ba439290af389ec5b7a1b48650d80) has zero supply; anyone can mint NEKO by depositing xSUSHI through nyan.

## Reviewer notes

### Mechanism

permit (nya.sol lines 114-132) hashes owner, spender, amount, nonces[owner]++ and deadline with the EIP-712 domain, calls ecrecover and requires the recovered address to equal the owner argument; line 123 rejects a zero owner, so an empty recovery never matches. A valid permit writes allowance[owner][spender] (line 130). approve (lines 100-104) writes allowance[msg.sender][spender] directly. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit reverts for an owner whose account takes real code; an EIP-7702 delegation still recovers. The contract has no ERC-1271 function (selector absent). batch (lines 156-163) delegatecalls only address(this), and no owner or upgrade function exists. At block 26,438,999 totalSupply is 0; the contract holds 0 ETH, 0 SUSHI, 0 xSUSHI and 0 BentoBox shares. nyan (lines 215-219) is external and mints NEKO from deposited xSUSHI, so supply can be created at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: the source has no isValidSignature, and selector 0x1626ba7e is absent from the deployed code (no1271).
- Ruled out: another signed function: permit is the only ecrecover in the source; no delegateBySig or other signature function exists.
- Ruled out: a locked path: approve (lines 100-104) sets the caller's own allowance with no signature (approve-body).
- Ruled out: a fixed-gas failure: permit calls ecrecover directly, not through a low-level call or gas cap, so it forwards all gas.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty (impl-slot), no owner function exists, and batch delegatecalls only address(this) (batch).
- Ruled out: value at this address: 0 ETH, 0 SUSHI, 0 xSUSHI and 0 BentoBox shares at the block (eth-bal, sushi-bal, xsushi-bal, bento-bal).
- Ruled out: an unused implementation: this is a standalone contract of 5,495 bytes (deployed); name() answers Neko Sushi and symbol() NEKO at the block (name, symbol).
- Ruled out: a replay of this code under EIP-8151: the dossier's scan and replays are empty, so evidence is verified source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
