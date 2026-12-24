---
id: account-c19ee7b6-signed-shortcut-lost
format: 2
title: Wallet owner with real code loses signing but still calls its wallet directly
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  name: Account
  code: verified
  code_url: https://etherscan.io/address/0x77050491c668f2daebc6e2036723003c856cbaf0#code
  proxy_of: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  copies: 1
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Wallet owner moving to real code: act by direct execute calls, or move the funds to a new wallet first.'
evidence_level: source
checks:
- id: rec
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: contracts/accounts/Account.sol
  line: 118
  has: if (owner != hash.recover(userOp.signature))
  says: each signed operation's signature is recovered with ECDSA and compared with the stored owner
  for:
  - evidence-1
  - what
- id: refuse
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: contracts/accounts/Account.sol
  line: 119
  has: return SIG_VALIDATION_FAILED;
  says: any other recovered address refuses the operation
  for:
  - evidence-1
  - what
- id: exec
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: contracts/accounts/Account.sol
  lines:
  - 105
  - 110
  has: msg.sender == address(entryPoint()) || msg.sender == owner,
  says: execute and executeBatch accept the EntryPoint or the owner as caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: init
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: contracts/accounts/Account.sol
  line: 100
  has: owner = anOwner;
  says: initialization writes the stored owner
  for:
  - notes
- id: ep
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: '@account-abstraction/contracts/core/BaseAccount.sol'
  line: 54
  has: 'require(msg.sender == address(entryPoint()), "account: not from EntryPoint");'
  says: validateUserOp runs only when the EntryPoint calls it
  for:
  - what
  - justification

- id: owner
  call: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  fn: owner()(address)
  is: '0xAf681bb15172DaE5026497Af7AB60ea5Eb441C9a'
  says: the wallet's stored owner at the block
  for:
  - what
  - whose
- id: slot0
  storage: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  slot: '0x0'
  is: '0x00000000000000000000af681bb15172dae5026497af7ab60ea5eb441c9a0001'
  says: slot 0 holds the initialized flag 1 and the owner address
  for:
  - notes
- id: ownerc
  code: '0xaf681bb15172dae5026497af7ab60ea5eb441c9a'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - justification
- id: nonce
  call: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  fn: getNonce()(uint256)
  is: 1
  says: the EntryPoint nonce of the wallet is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  is: 0
  says: the wallet holds no ETH
  for:
  - evidence-2
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  is: 1000000000000000000
  says: the wallet holds 1 DAI
  for:
  - evidence-2
  - whose
- id: direct
  call: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  data: '0xb61d27f6000000000000000000000000af681bb15172dae5026497af7ab60ea5eb441c9a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaf681bb15172dae5026497af7ab60ea5eb441c9a'
  is: 0x
  says: a direct execute call from the owner succeeds without a signature
  for:
  - action
  - justification
  - what
- id: other
  call: '0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4'
  data: '0xb61d27f6000000000000000000000000af681bb15172dae5026497af7ab60ea5eb441c9a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000099999'
  reverts_with: 'account: not Owner or EntryPoint'
  says: the same call from another address reverts with the caller gate's message
  for:
  - notes
- id: noupg1
  selector: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  fn: upgradeTo(address)
  absent: true
  says: the implementation code has no upgradeTo selector
  for:
  - notes
- id: noupg2
  selector: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation code has no upgradeToAndCall selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction
  for:
  - what
- id: erc1271
  source: '0x77050491c668f2daebc6e2036723003c856cbaf0'
  file: contracts/accounts/Account.sol
  line: 173
  has: if (recoverSigner(_hash, _signature) == owner) {
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address is the stored owner
  for:
  - evidence-1
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.6 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c19ee7b6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleAccount-style wallet with a fixed owner; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed:
    no-vouch. The owner''s signed operations and ERC-1271 answers are lost, and it still calls execute directly.
    The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature compares ECDSA with the stored owner in validation (113-121), isValidSignature the same (168-178); execute is open to the owner (105-110); initialize is the only writer."
  claims: "a1be06ecf21a2481c3616c0c422f922aa2b07770aefa5d738ca0f08763e34fc3"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "ec12794a80d707d6a005d1c6dac53cfe6bd0ef1c0de5586b49b53c9be423fb6f"

related: []
---

## What happens

This ERC-4337 wallet runs signed operations and answers signed messages only when ECDSA recovers its stored owner. An owner whose account takes real code can bundle its own operation on EntryPoint v0.6, so its wallet vouches; it can still call the wallet directly.

## Evidence

- [Account](https://etherscan.io/address/0x77050491c668f2daebc6e2036723003c856cbaf0#code) accepts a signed operation when the recovered address is the stored owner, and lets the owner call execute directly.
- [The wallet](https://etherscan.io/address/0xc19ee7b6e4204dca883d4eb8449ee5f25cf0a0e4) holds 1 DAI and no ETH, and has run one signed operation.

## Reviewer notes

### Mechanism

An ERC-1967 proxy of the verified Account 0x77050491c668f2daebc6e2036723003c856cbaf0, a SimpleAccount variant on EntryPoint 0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789. validateUserOp (BaseAccount.sol line 44, gate at line 54) runs only for the EntryPoint, then _validateSignature (Account.sol lines 113-121) recovers the signature with OpenZeppelin ECDSA and returns SIG_VALIDATION_FAILED unless it equals the stored owner (lines 118-119). isValidSignature (lines 168-178) answers ERC-1271 the same way, through a raw ecrecover (line 239). The owner is written only by initialize (line 100), which has run (slot 0 holds the owner and the initialized flag); no function rewrites it and the implementation has no upgrade function, so the owner key is fixed. execute and executeBatch are open to the EntryPoint or the owner directly (lines 105-110): the owner's own calls need no signature, so the signed operation is a shortcut beside a direct path. The owner is an account without code that has sent no transaction (presumed live); the wallet has run one signed operation (getNonce 1). The holder can send EntryPoint v0.6 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151. The direct execute call never needed a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: validation only compares the recovered address with the owner (lines 118-119).
- Ruled out: an empty recovery matching the owner: the owner is set at the block (owner, slot0), so a recovery that returns nothing is refused (line 119).
- Ruled out: a rotation or upgrade path for the owner key: initialize is the only writer (line 100) and has run (slot0); the implementation has no upgradeTo or upgradeToAndCall selector (noupg1, noupg2).
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's recover gives the precompile all remaining gas; the dossier lists no replay for this code.
- Ruled out: nothing fails with nobody migrating: the owner has no code at the block (ownerc) and the direct execute passes for the owner (direct) and reverts for another caller (other).
- Covered by the amended text: The holder can send EntryPoint v0.6 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
