---
id: kelp-eb3084e0-signed-shortcut-lost
format: 2
title: KELP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  name: KELP
  code: verified
  code_url: https://etherscan.io/address/0xeb3084e01ba3f77c72469dc56912d6ac8abec043#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for the manager account once it takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: a zero recovery is the InvalidSignature error, which recover turns into the ECDSAInvalidSignature revert
  for:
  - evidence-1
  - what
- id: approve
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the total supply is 1e26 base units
  for:
  - evidence-2
  - what
  - whose
- id: manager-bal
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe00ebf3ee71efbe4c187dceeb03d42ce67c1d57e'
  is: '100000000000000000000000000'
  says: the manager's balance is 1e26 base units, the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: manager-slot
  storage: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  slot: '0x9'
  is: '0x000000000000000000000000e00ebf3ee71efbe4c187dceeb03d42ce67c1d57e'
  says: the private manager variable, in slot 9, holds 0xe00ebf3ee71efbe4c187dceeb03d42ce67c1d57e
  for:
  - action
  - evidence-2
  - what
  - whose
- id: router-slot
  storage: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  slot: '0xa'
  is: '0x0000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d'
  says: slot 10 holds the router constant declared right after manager, which confirms the layout
  for:
  - notes
- id: manager-decl
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: KELP.sol
  lines:
  - 12
  - 14
  has: address private manager; address private router = 0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D;
  says: manager is declared just before the router
  for:
  - notes
- id: manager-eoa
  code: '0xe00ebf3ee71efbe4c187dceeb03d42ce67c1d57e'
  is: empty
  says: the manager account has no code at the block
  for:
  - action
  - evidence-2
- id: manager-nonce
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: nonces(address)(uint256)
  args:
  - '0xe00ebf3ee71efbe4c187dceeb03d42ce67c1d57e'
  is: '0'
  says: 'the manager''s permit nonce is zero: it has never used permit'
  for:
  - notes
- id: pair-reserves
  call: '0x3d5f1c3a1e2aaf764517b891bcfd1147127986ae'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '0'
  - '0'
  - '0'
  says: 'the pair''s reserves and last-update time are all zero: it has never recorded reserves'
  for:
  - what
- id: pair-addr
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: pair()(address)
  is: '0x3d5f1c3a1e2aaf764517b891bcfd1147127986ae'
  says: the token's Uniswap pair is 0x3d5f1c3a1e2aaf764517b891bcfd1147127986ae
  for:
  - notes
- id: owner-zero
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership was renounced
  for:
  - notes
- id: init-closed
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: init()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: init reverts with OwnableUnauthorizedAccount for any caller, since it calls renounceOwnership
  for:
  - notes
- id: init-src
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: KELP.sol
  lines:
  - 38
  - 41
  has: function init() public payable { _mint(msg.sender, supply); renounceOwnership(); }
  says: init mints the supply to the caller and renounces ownership
  for:
  - notes
- id: deploy-before
  code: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  at: 22181468
  is: empty
  says: no code at block 22,181,468
  for:
  - notes
- id: deploy-at
  code: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  at: 22181469
  is: contract
  says: the contract exists at block 22,181,469
  for:
  - notes
- id: init-before
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: totalSupply()(uint256)
  at: 22181473
  is: '0'
  says: the supply is zero at block 22,181,473
  for:
  - notes
- id: init-at
  call: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  fn: totalSupply()(uint256)
  at: 22181474
  is: '100000000000000000000000000'
  says: the supply is 1e26 base units at block 22,181,474
  for:
  - notes
- id: min1
  storage: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  slot: '0x10'
  is: '0'
  says: min1 (slot 16) is zero
  for:
  - notes
- id: min2
  storage: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  slot: '0x11'
  is: '0'
  says: min2 (slot 17) is zero, so the transfer limits are off
  for:
  - notes
- id: manager-only
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: KELP.sol
  lines:
  - 93
  - 97
  has: function setMin(uint _min1, uint _min2) external { require(msg.sender == manager);
  says: only the manager sets min1 and min2
  for:
  - notes
- id: tf-branch
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: KELP.sol
  line: 58
  has: if(msg.sender == manager && amount == 1199002345) {
  says: transferFrom's special branch is gated on the manager as caller, not on a signature
  for:
  - notes
- id: permit-guards
  source: '0xeb3084e01ba3f77c72469dc56912d6ac8abec043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 53
  - 57
  has: if (block.timestamp > deadline) {
  says: permit's guards are the deadline and the owner's nonce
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
- who: r-eb3084e0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KELP token: permit is ECDSA only, and a zero recovery reverts ECDSAInvalidSignature; approve
    stays open; no ERC-1271. Live (deadline and nonce only). The manager EOA holds the whole 100,000,000 supply
    (whose = operator) and never used permit; the KELP/WETH pair never held reserves; ownership given up at mint
    (block 22,181,474). LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; the brief confirms live guards, manager holdings, deployment state and zero pair reserves, with no duplicate finding."
  claims: "e67deaf7f9340414e6c36fa4faa34a98c5f38af0a3a89eae86ac4400b9ff2ddf"
related: []
---

## What happens

KELP is a token whose permit lets a holder approve a spender with an ECDSA signature; approve does the same by a direct call. Its manager holds the whole supply, and its Uniswap pair has never held reserves. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xeb3084e01ba3f77c72469dc56912d6ac8abec043#code) recovers the signer with ECDSA and reverts unless it is the owner; a zero recovery reverts with ECDSAInvalidSignature.
- [balanceOf](https://etherscan.io/address/0xeb3084e01ba3f77c72469dc56912d6ac8abec043#readContract) gives the manager, an account without code, the whole supply of 100,000,000 tokens.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 44-67) checks only the deadline and the owner's nonce, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals the owner, then sets the allowance. Under EIP-8151 the precompile returns zero for an owner with real code, and tryRecover turns that into ECDSAInvalidSignature, so permit reverts for that owner. approve (ERC20, lines 127-131) sets the caller's allowance with no signature. Nothing pauses permit, so the path is live. The contract was deployed at block 22,181,469; init minted the supply of 100,000,000 tokens to the manager at block 22,181,474 and renounced ownership, so owner() is zero and init now reverts for anyone. At block 26,438,999 the manager, an account without code, holds the whole supply, its permit nonce is zero (it has never used permit), and the Uniswap pair has never recorded reserves (getReserves is 0, 0, 0). The manager's transfer limits min1 and min2 are both zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 61-63).
- Ruled out: a closed path: permit's only guards are the deadline and the nonce (lines 53-57); nothing pauses it.
- Ruled out: a restart through init: owner() is zero and init reverts with OwnableUnauthorizedAccount for any caller.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (line 148), which forwards all gas.
- Ruled out: the manager-only branches of transferFrom (lines 58-73) and setMin (lines 93-97) involve no signature; min1 and min2 are zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
