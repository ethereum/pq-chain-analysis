---
id: bitkoicore-6b9101e1-signed-shortcut-lost
format: 2
title: BitKoiCore users lose relayed calls once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A user whose account takes real code loses the signed relay; calling approve or transfer directly
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  name: BitKoiCore
  code: verified
  code_url: https://etherscan.io/address/0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47510c0cda98a9110f3f860e6650ae992b705441'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and transferFrom directly instead of using a
  relay.
evidence_level: source
checks:
- id: erc721
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  line: 1154
  has: contract ERC721 is Context, ERC165, IERC721, IERC721Metadata
  says: the token logic is ERC-721
  for:
  - evidence-3
  - what
- id: relay-selector
  selector: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: executeMetaTransaction is in the deployed runtime code
  for:
  - evidence-1
  - what
- id: relay-entry
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 386
  - 420
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a valid signature from the named user before running the call
  for:
  - action
  - evidence-1
  - what
- id: relay-call
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 413
  - 416
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the function signature and the user address appended
  for:
  - evidence-1
  - what
- id: verify
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 442
  - 457
  has: signer == ecrecover(
  says: verify compares the named signer with ecrecover of the EIP-712 hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: msgsender-override
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 1772
  - 1779
  has: return ContextMixin.msgSender();
  says: _msgSender returns ContextMixin.msgSender()
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sender-relayed
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 108
  - 118
  has: mload(add(array, index))
  says: on a self-call, msgSender reads the last 20 bytes of calldata as the sender
  for:
  - evidence-1
  - what
- id: sender-direct
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 118
  - 121
  has: sender = payable(msg.sender);
  says: otherwise msgSender returns msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 1247
  - 1257
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve authorises _msgSender and records the approval
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval-all
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 1271
  - 1276
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records approval for _msgSender
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  source: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  file: BitKoiCore.sol
  lines:
  - 1288
  - 1297
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises _msgSender and transfers the token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: user-code
  code: '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  is: empty
  says: the named account has no code at the block
  for:
  - notes
- id: relay-ok
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x17adba8acc2d516a64e4aef232012935831589521bdc3631d746d6b512402fa8'
  - '0x770bf798b16a5b96780fcb7e8ef400dd2f69837d7d311c0e64dee9a9a9f1ec9e'
  - 28
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a valid ECDSA signature by the named account is accepted and the relayed approval runs
  for:
  - evidence-1
  - what
- id: relay-bad
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x9bfd629b6ba432062e7563c47e5e206eaf5c1eaee0806721b1260ebdd8aa91b0'
  - '0x084d59ec95d9b5eae4743772ea439ebcda25e4fd093af442644902b039cd759c'
  - 28
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signer and signature do not match
  says: a signature by another key is refused
  for:
  - what
- id: stub-1271
  call: '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  data: '0x1626ba7e'
  override:
    '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code at the named user answers the ERC-1271 magic value
  for:
  - notes
- id: relay-bad-stub
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x9bfd629b6ba432062e7563c47e5e206eaf5c1eaee0806721b1260ebdd8aa91b0'
  - '0x084d59ec95d9b5eae4743772ea439ebcda25e4fd093af442644902b039cd759c'
  - 28
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signer and signature do not match
  override:
    '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a wrong key is still refused when the named user has code answering ERC-1271
  for:
  - justification
  - what
- id: direct
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40'
  override:
    '0x17c0d5cfa9161210d938d8d2999cd290acc8ca40':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
  says: the same approval called directly by an account with real code succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: totalSupply()(uint256)
  is: 214
  says: 214 tokens exist at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: minting
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: allowMinting()(bool)
  is: true
  says: minting is open at the block
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  is: 0
  says: the contract itself holds no tokens at the block
  for:
  - notes
- id: no-proxy
  storage: '0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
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
- who: r-6b9101e1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BitKoiCore at 0x6b9101e1 is an unpaused ERC-721 collection of 214 tokens with minting open (gen0CreatedCount
    86 < cap 289): executeMetaTransaction recovers userAddress with ecrecover and requires the signature to match,
    then self-calls with the user appended so msgSender reads it, beside direct approve/setApprovalForAll/transferFrom
    from the caller. No ERC-1271 selector; a relayed setApprovalForAll succeeds and a wrong key reverts. A signer
    whose account takes real code loses the relayed call only; the direct call stays and an EIP-7702 delegation
    keeps it. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction recovers the user with ecrecover and requires it to match, no ERC-1271, beside direct approve/transferFrom; 214 tokens, unpaused, minting open."
  claims: "79ceafa1ec437022b7bd1038d2cee6def6167b0fe33b12bfe2080647eb962907"
related: []
---

## What happens

BitKoiCore is an unpaused ERC-721 collection of 214 tokens; minting is open. A relayer runs a user's ECDSA-signed approval or transfer after ecrecover matches the user. If that account has real code, relayed calls fail; direct calls still work, nothing is locked; an EIP-7702 delegation still works.

## Evidence

- [The verified source](https://etherscan.io/address/0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab#code) checks a relayed call's ECDSA signature with ecrecover and runs it as the named user.
- [The source](https://etherscan.io/address/0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab#code) takes the caller directly for approve, setApprovalForAll and transferFrom when a call is not relayed.
- At the [contract](https://etherscan.io/address/0x6b9101e119de66808e05e28cf3baa9f3cbd4d3ab#code), 214 tokens exist, it is not paused, and minting is open.

## Reviewer notes

### Mechanism

NativeMetaTransaction.executeMetaTransaction (BitKoiCore.sol lines 386-420) builds a MetaTransaction from nonces[userAddress], requires verify() (lines 442-457), which returns userAddress == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS), increments the nonce and calls address(this) with functionSignature ++ userAddress. ERC721Tradable._msgSender (lines 1772-1779) returns ContextMixin.msgSender (lines 103-121): when msg.sender == address(this) it reads the last 20 bytes of calldata, otherwise msg.sender. ERC721 approve (1247-1257), setApprovalForAll (1271-1276) and transferFrom (1288-1297) authorise _msgSender(), so a relayed call acts as userAddress while a direct call acts as msg.sender. Under EIP-8151 ecrecover returns nothing once userAddress has real code, so verify() returns false and executeMetaTransaction reverts 'Signer and signature do not match'; an EIP-7702 delegation still recovers. Direct calls need no signature. breedWith, hatchBitKoi and mintGen0Egg use raw msg.sender, so the relay cannot run them as the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verify() compares only ecrecover with the named user (lines 442-457); the isValidSignature selector is absent from the runtime code, and a wrong key is refused even with code at the named user that answers the ERC-1271 magic value.
- Ruled out: Not a fixed-gas failure: the Solidity ecrecover built-in is called directly (line 452), so it forwards all remaining gas.
- Ruled out: Not a later re-check: the signature is verified in the same call that executes the action (lines 399-416), not after another party relied on it.
- Ruled out: Not a stored key or the account's own logic: the recovered address is compared with the named user argument, and the same act stays open by a direct call.
- Ruled out: Not an unused implementation or retired copy: the address is not a proxy (EIP-1967 slot empty) and runs its own state; paused() is false, totalSupply() is 214, allowMinting() is true, and balanceOf(this) is 0.
- Ruled out: No replay cited: the dossier lists no scan families or replays; evidence is the verified source and calls at block 26,438,999.
- Ruled out: One address only: the dossier lists no copies of this code; the card's facts and state reads are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
