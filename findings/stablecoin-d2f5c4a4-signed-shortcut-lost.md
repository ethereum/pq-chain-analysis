---
id: stablecoin-d2f5c4a4-signed-shortcut-lost
format: 2
title: StableCoin permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  name: StableCoin
  code: verified
  code_url: https://etherscan.io/address/0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by direct call instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: code
  code: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  is: contract
  bytes: 15014
  says: the address holds 15,014 bytes of contract code, the code the verified source describes
  for:
  - what
- id: permit
  source: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  file: StableCoin.sol
  lines:
  - 846
  - 847
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: permit accepts a signature only when ECDSA recovers the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  file: StableCoin.sol
  lines:
  - 315
  - 317
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialize-fn
  source: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  file: StableCoin.sol
  line: 869
  has: function initialize(string memory _name, string memory _symbol) public initializer
  says: initialize is a public entry point anyone can call
  for:
  - what
- id: mint-fn
  source: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  file: StableCoin.sol
  line: 880
  has: function mint(uint256 amount) external onlyOwner returns (bool)
  says: after initialization its owner can mint tokens to holders
  for:
  - notes
- id: uninit
  storage: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: 'the initializer flag is at its start value: initialize has never run'
  for:
  - what
- id: not-proxy
  storage: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
- id: owner
  call: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set at the block
  for:
  - notes
- id: supply
  call: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block, so there are no holders
  for:
  - what
- id: permit-fn
  selector: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - notes
- id: approve-fn
  selector: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  fn: approve(address,uint256)
  says: the deployed code dispatches approve
  for:
  - notes
- id: no-1271
  bytecode: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: recovery-gas
  bytecode: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  has: 0390855afa
  says: 'the runtime''s one STATICCALL, the recovery precompile call, carries GAS right before it: the recovery
    gets the remaining gas'
  for:
  - what
- id: no-fixed-gas
  bytecode: '0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8'
  has: 610bb8fa
  absent: true
  says: no constant gas amount is pushed immediately before a static call in the runtime code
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
- who: r-d2f5c4a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StableCoin, a standalone ERC20Permit token never initialized at the block: initializer flag 0, owner
    0x0, totalSupply 0, and initialize (line 869) is public, so anyone can initialize it and its owner can then
    mint. Kept as PQ-19 INFORMATIONAL migration notice: permit recovers with ECDSAUpgradeable.recover (lines 846-847)
    and reverts unless the signer equals the named owner, with no ERC-1271 path in code, so a holder whose account
    takes real code loses permit, while direct approve still works — impact liveness, value.usd 0. One permissionless
    call from live, so per the basedtoken and tethertoken precedent it stays a notice, not a removal. Fix: tell
    holders to approve by direct call once their accounts take real code. No corrections: author and refuter agreed
    on every field, and verify_card (another model, from --prepare) accepted; the study''s LOW rating is re-rated
    to INFORMATIONAL by the migration-notice rubric.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit recovers with ECDSA and no 1271 path, approve stays open, the token is uninitialized with no supply, and anyone can still initialize it, so the holder the notice speaks of can arise."
  claims: "e6a53441d8ee7d8ed3b50e6467e8836b9c712138bc3e2f12d2699c1ac587298b"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. It was never initialized: it has no supply and no holders, and anyone can still initialize it.

## Evidence

- [permit](https://etherscan.io/address/0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8#code) recovers the signature with ECDSA and requires the signer to equal the owner named in the call; the code holds no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd2f5c4a4cb81e884aab0797dc87f4b8e11c4c3a8#code) sets the caller's allowance with no signature, so the same act stays open by a direct call.

## Reviewer notes

### Mechanism

permit (lines 834-849) builds the EIP-2612 digest from the holder's nonce and this contract's domain, recovers with ECDSAUpgradeable.recover (line 846) and requires the recovered signer to equal the owner named in the call (line 847); it then sets that allowance (line 848). recover reaches tryRecover, whose single ecrecover sits at line 740; a zero answer returns RecoverError.InvalidSignature (lines 741-742), which recover turns into the revert 'ECDSA: invalid signature'. In the deployed code this recovery is the runtime's one STATICCALL (bytes 0390855afa: SUB, SWAP1, DUP6, GAS, STATICCALL, right after the s-value bound check), so the precompile gets the remaining gas, and no constant gas amount precedes a static call. Under EIP-8151 that call returns nothing when the recovered account holds real code, so a holder whose account takes real code cannot pass the require; an EIP-7702 delegation still recovers. approve (lines 315-318) sets allowance[msg.sender][spender] with no signature. At block 26,438,999 the token was never initialized: the initializer flag is still 0 (slot 0), name and symbol are empty, owner is 0x0 and totalSupply is 0; initialize (line 869) is public and anyone can call it, and its owner can then mint (line 880).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code holds no isValidSignature selector (1626ba7e absent, and the legacy 20c13b0b too), and permit compares the recovered signer only with the owner named in the call (line 847).
- Ruled out: a fixed gas amount on the recovery: the runtime's one STATICCALL is the recovery precompile call, right after the s-value bound check, and carries GAS immediately before it (0390855afa present once), so the precompile gets the remaining gas; no constant gas amount is pushed immediately before a static call (610bb8fa absent), and the dossier lists no replay for this code.
- Ruled out: another signed function: the verified source holds one ecrecover (line 740), reached only from permit; no other function takes a signature.
- Ruled out: an implementation behind proxies or copies: the EIP-1967 implementation slot is 0, the code holds no DELEGATECALL, and the dossier lists no other address running this code, so the card is this address alone.
- Ruled out: a closed path: initialize is public (line 869) and the initializer flag is still 0 (slot 0), so the token can still be initialized and its owner can mint (line 880); the holder the notice speaks of can arise.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
