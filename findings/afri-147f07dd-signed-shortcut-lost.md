---
id: afri-147f07dd-signed-shortcut-lost
format: 2
title: AFRi holders whose accounts take real code lose relayed meta-transfers
status: confirmed
severity: INFORMATIONAL
justification: 'An admin sends the signed call and is paid nothing, so a holder with real code cannot vouch; direct calls stay.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  name: AFRi
  code: verified
  code_url: https://etherscan.io/address/0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to use transfer and approve directly before moving to real code; a new deployment could add
  ERC-1271.
evidence_level: source
checks:
- id: contract
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  line: 4085
  has: contract AFRi is ERC20, Ownable2Step, EIP712 {
  says: AFRi is an ERC20 token contract
  for:
  - what
- id: only-admin
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4115
  - 4118
  has: 'require(_admins[msg.sender], "AFRi: caller is not an admin");'
  says: onlyAdmin requires the caller to be an admin
  for:
  - evidence-1
  - what
- id: meta-transfer
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4156
  - 4164
  has: function metaTransfer(
  says: metaTransfer is an admin call that takes a holder's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-approve
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4198
  - 4206
  has: function metaApprove(
  says: metaApprove is an admin call that takes a holder's signature
  for:
  - evidence-1
  - what
- id: recover-transfer
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4180
  - 4181
  has: 'require(signer == from, "AFRi: invalid signature");'
  says: metaTransfer recovers the signer and requires it to equal from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-approve
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4222
  - 4223
  has: 'require(signer == owner, "AFRi: invalid signature");'
  says: metaApprove recovers the signer and requires it to equal owner
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  line: 940
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: direct-transfer
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4250
  - 4252
  has: return super.transfer(to, amount);
  says: transfer stays open as a direct ERC20 call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4258
  - 4260
  has: return super.approve(spender, amount);
  says: approve stays open as a direct ERC20 call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-call
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  is: true
  says: a direct transfer succeeds for the token's own address with no signature
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  is: true
  says: a direct approval succeeds for the token's own address with no signature
  for:
  - evidence-2
  - what
- id: non-admin
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  data: '0xe6d33f7b000000000000000000000000eb9260c4d058eb5b9e4b01bbb038045cf794e363000000000000000000000000147f07dddd5a3bca6c21f480ad13a9e19a82c7e50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  from: '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
  reverts_with: 'AFRi: caller is not an admin'
  says: metaTransfer reverts for the owner, who is not an admin
  for:
  - what
- id: owner
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: owner()(address)
  is: '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
  says: the owner at the block is 0xeb92…e363
  for:
  - notes
- id: owner-code
  code: '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
  is: empty
  says: the owner is a plain key account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
  is: 3
  says: the owner key has sent 3 transactions
  for:
  - notes
- id: add-admin
  source: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  file: AFRi.sol
  lines:
  - 4123
  - 4129
  has: function addAdmin(address admin) public onlyOwner {
  says: the owner can add an admin who can then relay meta-transfers
  for:
  - notes
- id: no-1271
  selector: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
- id: no-1271-legacy
  selector: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the token has no legacy ERC-1271 selector
  for:
  - evidence-3
- id: total-supply
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: totalSupply()(uint256)
  is: '11972901910000000000'
  says: the token has a nonzero supply at the block
  for:
  - notes
- id: self-balance
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  is: '397232000000000000'
  says: the token contract holds some of its own token
  for:
  - notes
- id: no-proxy
  storage: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so it is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: admin-a
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: isAdmin(address)(bool)
  args:
  - '0x0a55989d4f0932bee2fd7fe14a25146971bd3793'
  is: true
  says: the admin added by the AdminAdded log at block 23,499,996 is an admin at the block
  for:
  - what
- id: admin-b
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: isAdmin(address)(bool)
  args:
  - '0x41c4641059ddc3877f2a291707a8cf8dd3939f45'
  is: true
  says: the admin added by the AdminAdded log at block 24,751,290 is an admin at the block
  for:
  - what
- id: admin-owner
  call: '0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5'
  fn: isAdmin(address)(bool)
  args:
  - '0xeb9260c4d058eb5b9e4b01bbb038045cf794e363'
  is: false
  says: the owner is not an admin
  for:
  - notes
- id: "pays"
  source: "0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5"
  file: "AFRi.sol"
  line: 4193
  has: "_transfer(from, address(this), gasCostUSD);"
  says: "the gas charge goes to the token contract, not to the admin"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-147f07dd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-187, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice with unfixed: no-vouch: AFRi''s metaTransfer and metaApprove
    are onlyAdmin, recover the holder''s EIP-712 signature with ECDSA and compare it with the holder, while direct
    transfer and approve stay open; the admin sends the call so the holder''s code cannot vouch. Reader correction:
    answered the open question from AdminAdded logs (blocks 23,499,996 and 24,751,290, no AdminRemoved) and isAdmin
    calls at the block: 0x0a55… and 0x41c4… are admins, the owner is not; card is confirmed. Author and refuter
    agree on the rest. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: AFRi's metaTransfer and metaApprove are onlyAdmin, recover the holder's EIP-712 signature with ECDSA and compare it with the holder, while transfer and approve stay open directly; the admin sends the call so the holder's code cannot vouch, unfixed no-vouch; reader correction answered the open admin question: two admins are set at the block (isAdmin true for both, false for the owner); no other card covers this contract."
  claims: "2c800213f8349766739aff7eb031cd41366c782770073fa568717303f1d1ff2b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An admin sends the call and earns nothing: the gas charge stays in the token contract, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "37af87925f892d8085e6bb794d88e2b427f010552ccab7757fd302c0543f2fa3"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only-admin, meta-transfer and pays show the admin sends and the gas charge stays in the token contract, so it earns nothing: a set party, no-vouch holds"
  claims: "37af87925f892d8085e6bb794d88e2b427f010552ccab7757fd302c0543f2fa3"
related: []
---

## What happens

AFRi is an ERC20 token. An admin calls metaTransfer or metaApprove on a holder's signature. The gas cost it charges stays in the token contract, so the admin earns nothing and a holder with real code cannot vouch in its call. Direct transfer and approve stay.

## Evidence

- [metaTransfer and metaApprove](https://etherscan.io/address/0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5#code) recover the holder's signature and require it to equal from or owner.
- [transfer and approve](https://etherscan.io/address/0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5#code) remain open to the holder directly, with no signature.
- [ECDSA.recover](https://etherscan.io/address/0x147f07dddd5a3bca6c21f480ad13a9e19a82c7e5#code) calls the ecrecover precompile; no ERC-1271 path exists.

## Reviewer notes

### Mechanism

AFRi is an ERC20 token at 0x147f… (verified source, not a proxy). metaTransfer (AFRi.sol lines 4156-4196) and metaApprove (lines 4198-4238) are onlyAdmin: line 4116 requires _admins[msg.sender]. Each hashes an EIP-712 struct with _hashTypedDataV4, recovers the signer with ECDSA.recover (hash.recover(signature), lines 4180 and 4222), and requires signer == from (line 4181) or signer == owner (line 4223). On a match it marks the nonce used, transfers tokens or sets the allowance, and moves gasCostUSD in AFRi to the contract (lines 4190-4193 and 4232-4235). ECDSA.recover calls ecrecover (line 940); no ERC-1271 path exists. The holder keeps direct transfer (lines 4250-4252, super.transfer) and approve (lines 4258-4260). Under EIP-8151 ecrecover returns no address once the recovered account has real code, so a holder whose account takes real code cannot use the relayed path; an EIP-7702 delegation still recovers. Only an admin can send these calls. gasCostUSD goes to the token contract, which has no function that pays it out, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The owner (0xeb92…, EOA, nonce 3) can add admins with addAdmin (lines 4123-4129); at the block two admins are set (0x0a55…, 0x41c4…), the owner is not one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored-key comparison: the recovered address is compared with the from argument (line 4181) or the owner argument (line 4223), not with a stored key; onlyAdmin checks msg.sender separately (line 4116).
- Ruled out: An ERC-1271 path: no isValidSignature selector is in the code; ECDSA.recover is the only check.
- Ruled out: A signature rechecked later: the signature is checked in the same call that acts on it (lines 4164-4196 and 4206-4238); no stored signature is read later.
- Ruled out: A direct call for the same act: transfer and approve stay open to the holder (lines 4250-4260), so the signed path is a shortcut, not the only exit.
- Ruled out: A closed path: the owner is a live EOA with no code (nonce 3), and two admins are set at the block: 0x0a55… (AdminAdded, block 23,499,996) and 0x41c4… (AdminAdded, block 24,751,290), isAdmin true for both and false for the owner; addAdmin and removeAdmin stay with the owner (lines 4123-4135).
- Ruled out: A proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgrade selector; the code is fixed.
- Ruled out: Warming the signer does not help: under the amended text ecrecover still returns no address for an account with real code unless its own code vouches first, and the admin sends this call.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: an admin sends the call and earns nothing: the gas charge stays in the token contract, so it stays no-vouch.
