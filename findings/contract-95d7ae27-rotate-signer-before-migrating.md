---
id: contract-95d7ae27-rotate-signer-before-migrating
format: 2
title: Staking contract's withdrawal signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Withdrawals stop if the stored signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  code: bytecode
  code_url: https://etherscan.io/address/0x95d7ae279fb63dbd008747243afb09da3e007c43#code
  proxy_of: '0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa46c4b96345c2162430f14b56d87631fc5f3c8a7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f'
  has: '6000600187878787604051600081526020016040526040516127069493929190614'
  says: the code calls the ecrecover precompile (address 1) with the hash, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: signer-compare
  bytecode: '0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f'
  has: 609760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: the code compares an address with the one stored in slot 0x97, the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  fn: signer()(address)
  is: '0x7e8bd9cc054dd516003d09f4e64d92cefea67c12'
  says: the stored signer at the block
  for:
  - what
- id: signer-slot
  storage: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  slot: '0x97'
  is: '0x0000000000000000000000007e8bd9cc054dd516003d09f4e64d92cefea67c12'
  says: slot 0x97 holds the signer
  for:
  - notes
- id: signer-eoa
  code: '0x7e8bd9cc054dd516003d09f4e64d92cefea67c12'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: wrong-signer
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  from: '0x0000000000000000000000000000000000000002'
  data: '0x05e1c27a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f16ea9a3478698f695fd1401bfe27e9e4a7e8e3da94aa72b021125e31fa899cc573c48ea3fe1d4ab61a9db10c19032026e3ed2dbccba5a178235ac27f94504311c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer error
  says: a withdrawal signed by a key other than the stored signer is refused at the signer check
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  fn: owner()(address)
  is: '0x3b5594344a687e03984080b11d1e22239cac7bb2'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x3b5594344a687e03984080b11d1e22239cac7bb2'
  is: 20
  says: the owner's account has sent transactions
  for:
  - notes
- id: set-signer-owner
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  from: '0x3b5594344a687e03984080b11d1e22239cac7bb2'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can call setSigner to install a new signer
  for:
  - action
  - justification
  - what
- id: set-signer-other
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  from: '0x0000000000000000000000000000000000000002'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the signer
  for:
  - action
  - what
- id: clh-self
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  fn: CLH()(address)
  is: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  says: the staking token is set to this address itself
  for:
  - what
- id: stake-reverts
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  from: '0x0000000000000000000000000000000000000002'
  fn: stake(uint256,uint256,bool)()
  args:
  - 1
  - 1
  - false
  reverts_with: 'SafeERC20: low-level call failed'
  says: a stake call reverts at the token transfer
  for:
  - what
- id: note-supply
  call: '0xf1e78b211ae3b532650aab15ce5976f950cbb991'
  fn: totalSupply()(uint256)
  is: 0
  says: the staking credential (note()) has no tokens issued
  for:
  - what
- id: note
  call: '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  fn: note()(address)
  is: '0xf1e78b211ae3b532650aab15ce5976f950cbb991'
  says: note() names the staking credential contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95d7ae279fb63dbd008747243afb09da3e007c43'
  is: 0
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-95d7ae27, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL and dormant: breaks only if the signer moves its account to code, and the
    owner can replace it with setSigner; staking cannot run until an upgrade; stays a candidate on unverified code;
    refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer slot 0x97 compared after ecrecover, wrong key reverts 'signer error', owner-only setSigner replaces it; dormant state (CLH self, stake reverts, note supply 0) re-read on node"
  claims: "e5bf2d88326b0623c43d3f55b9abc3e77d9a80243ef6242755f40ae664d7eeb0"
related: []
---

## What happens

This staking contract pays withdrawals only on a signature from one stored signer key, which the owner can replace. If that key's account takes real code, withdrawals fail; an EIP-7702 delegation keeps working. It is dormant: its staking token is itself, stake reverts and no credential exists.

## Evidence

- The [contract's code](https://etherscan.io/address/0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f#code) recovers the signer with ecrecover and compares it with the stored signer, else it reverts with "signer error".

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy, read through the proxy. The withdrawal functions (selectors 0x05e1c27a, 0xe5c61c39, and withdraw 0xfe55892d) hash their arguments with the Ethereum Signed Message prefix, call the ecrecover precompile with all gas (GAS STATICCALL), and compare the result with the address in storage slot 0x97 (signer() returns it); a mismatch reverts with 'signer error'. A call with zero amount, empty arrays and a signature by an unrelated key reaches that check and reverts 'signer error'. setSigner (0x6c19e783) is owner-only (OpenZeppelin Ownable, slot 0x33) and writes slot 0x97. The owner is an account with no code that has sent 20 transactions. The signer has no code and nonce 0. Slot 0x99 (CLH()) holds the proxy's own address, so stake's token transfer calls the proxy itself, which has no such function, and stake reverts with 'SafeERC20: low-level call failed'. The staking credential NFT (note(), 'CLH Staking Credential') has total supply 0. Initialize is already done. The proxy admin contract is owned by the same owner, so an upgrade could change this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e does not appear in the implementation's code, and the recovered address is compared with the stored signer directly.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas.
- Ruled out: a closed path: the signature check is reachable today (a call reverts with 'signer error'), and the proxy admin's owner, an account that has sent transactions, can upgrade the code.
- Ruled out: the fourth recipe's set-aside: this row was added by a reader as the address in use, so it is reviewed here.

### Questions

- Which tokens, besides ETH (0 at the block), has this address ever received? No transfer log was read; the card makes no claim that it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
