---
id: wnxm-c4886ab7-signed-shortcut-lost
format: 2
title: wNXM permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The wrapper is empty at the block; a holder would lose only the signed path, and the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  name: wNXM
  code: verified
  code_url: https://etherscan.io/address/0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If holders appear, tell them to call approve directly once an account takes real code; permit stops for
  it.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  line: 759
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer through the ECDSA library
  for:
  - evidence-1
  - what
- id: match
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  line: 760
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  line: 763
  has: _approve(owner, spender, amount);
  says: a permit that passes stores the named owner's allowance
  for:
  - what
- id: zero
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  lines:
  - 684
  - 685
  has: ecrecover(hash, v, r, s); require(signer != address(0)
  says: the library calls the ecrecover precompile and reverts when it returns the zero address
  for:
  - what
- id: approve
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  lines:
  - 374
  - 375
  has: _approve(_msgSender(), spender, amount);
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrap-fn
  source: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  file: wNXM.sol
  lines:
  - 828
  - 830
  has: function wrap(uint256 _amount) external {
  says: wrap pulls NXM from the caller and mints the same amount to the caller
  for:
  - notes
- id: no-1271
  bytecode: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapper token exists at the block
  for:
  - evidence-2
  - justification
  - what
- id: backing
  call: '0xd7c49cee7e9188cca6ad8ff264c1da2e69d4cf3b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  is: '0'
  says: the wrapper holds no NXM at the block
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  is: '0'
  says: the wrapper holds no ETH at the block
  for:
  - evidence-2
  - what
- id: nxm-addr
  call: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  fn: NXM()(address)
  is: '0xd7c49cee7e9188cca6ad8ff264c1da2e69d4cf3b'
  says: the wrapped token is 0xd7c49cee7e9188cca6ad8ff264c1da2e69d4cf3b
  for:
  - notes
- id: nxm-symbol
  call: '0xd7c49cee7e9188cca6ad8ff264c1da2e69d4cf3b'
  fn: symbol()(string)
  is: NXM
  says: the wrapped token's symbol is NXM
  for:
  - notes
- id: whitelist
  call: '0xd7c49cee7e9188cca6ad8ff264c1da2e69d4cf3b'
  fn: whiteListed(address)(bool)
  args:
  - '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  is: 'false'
  says: the NXM token reports this wrapper as not whitelisted
  for:
  - notes
- id: canwrap
  call: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  fn: canWrap(address,uint256)(bool,string)
  args:
  - '0x000000000000000000000000000000000000fead'
  - '0'
  is:
  - 'false'
  - wNXM is not whitelisted
  says: the wrapper's canWrap view reports 'wNXM is not whitelisted'
  for:
  - evidence-3
- id: wrap-reverts
  call: '0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2'
  fn: wrap(uint256)
  args:
  - '0'
  from: '0x000000000000000000000000000000000000fead'
  reverts: true
  says: a zero-amount wrap from an arbitrary account reverts at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c4886ab7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Second wNXM deployment, dormant (0 transactions in 90 days, no supply, holds nothing, no proxy slots):
    the token''s permit recovers the holder''s ECDSA signature and requires it to name the owner, and approve sets
    the same allowance with no signature (wNXM.sol 374-375, 684-685, 759-763). Kept as a PQ-19 migration notice,
    INFORMATIONAL: a holder whose account takes real code loses only permit, the address holds nothing and direct
    calls keep working. The signed path is not closed for good: wNXM''s permit is gated on NXM''s internal whitelist,
    and an eth_call of addToWhiteList from NXM''s live operator (0x5407381b) returns true while a non-internal sender
    reverts, so the whitelist can reopen it — the author''s judgment, which the refuter confirmed live at the block.
    Fix: if holders appear, tell them to call approve directly once an account takes real code. No corrections:
    author and refuter both agreed; the refuter re-ran 19 checks at the block and the deployed code hash matches
    the dossier''s.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 17 checks re-ran ok; source shows permit = ECDSA.recover with require(signer == owner) and zero-revert (wNXM.sol 684-685, 759-763), approve direct (374-375), both ERC-1271 selectors absent, wrapper empty (supply 0, 0 NXM, 0 ETH)"
  claims: "65cd39ecd3792c610248fbb349d6eab09c176977a4e6f731e4f23759b17b4193"
related: []
---

## What happens

The wrapper has no supply and holds no NXM and no ETH at the block. permit sets an allowance only when the recovered address equals the owner named in the call. A holder whose account takes real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2#code) recovers the signature with ECDSA and requires the recovered address to equal the owner; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2#code) sets the caller's own allowance with no signature; at the block the wrapper has no supply, no NXM and no ETH.
- [canWrap](https://etherscan.io/address/0xc4886ab7b72a8707445d3e4bea5aab6e991d48e2#code) reports "wNXM is not whitelisted" and a zero-amount wrap from an arbitrary account reverts at the block.

## Reviewer notes

### Mechanism

permit (wNXM.sol lines 742-764) checks the deadline, hashes the EIP-712 permit struct over the owner's stored nonce, recovers the signer through the ECDSA library (line 759), and requires the recovered address to equal the owner named in the call (line 760) before storing the allowance (line 763). The library's recover calls the ecrecover precompile (line 684) and reverts on a zero result (line 685). Under EIP-8151 the precompile returns nothing when the recovered account holds real code, so an owner whose account takes real code makes permit revert with 'ECDSA: invalid signature'; an account holding an EIP-7702 delegation still recovers. There is no ERC-1271 branch: neither isValidSignature selector is in the runtime code. approve (lines 374-376) stores the caller's own allowance with no signature, so the same act stays open by a direct call. State at the block: totalSupply is 0, the wrapper holds 0 NXM and 0 ETH. Tokens are minted only in wrap (lines 828-831; the source's only mint call site), which pulls NXM from the caller; the NXM token reports the wrapper as not whitelisted (its whiteListed view returns false, and the wrapper's own canWrap view returns 'wNXM is not whitelisted'), and a zero-amount wrap from an arbitrary account reverts. The gate sits in the NXM token's whitelist, outside this contract: the wrapper has no owner or setter and is not upgradeable, so nothing in it can change its own state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and the permit source has no such branch (lines 742-764).
- Ruled out: Another signed function left out of this card: no function in the source recovers a signature except permit, through the ECDSA library it calls.
- Ruled out: The path being closed for good: the empty state is guarded by the NXM token's whitelist of this wrapper, not by anything in this contract, which has no owner or setter; the whitelist lives in the live NXM token, so the card states the dormancy instead of a closed path.
- Ruled out: A rated issue beside the notice: the signature is checked in the same call that spends it, so no other party holds a signature this contract re-checks later, and the ecrecover call is Solidity's opcode with all gas, not a fixed small amount.
- Ruled out: A duplicate of the other wNXM: the wNXM at 0x0d438f3b5175bebc262bf23753c1e53d03432bde is a different deployment (different verified source) that holds the live supply and has its own card; this address runs this code and has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
