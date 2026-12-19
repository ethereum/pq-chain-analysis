---
id: districtroot-4ae7341c-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A relayed call needs ecrecover to return the user; the user's own direct calls stay declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  name: DistrictRoot
  code: verified
  code_url: https://etherscan.io/address/0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184#code
  copies: 1
  upgradeable: 'no'
  admin: '0x322ec78cc94b04410ac43c2c8da7013a294bae3d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/nft/DistrictRoot.sol
  has: contract DistrictRoot is
  says: the contract declaration line names DistrictRoot
  line: 22
  for:
  - name
- id: exec-header
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: executeMetaTransaction is declared on line 24
  line: 24
  for:
  - evidence-1
- id: exec-body
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: executeMetaTransaction requires verify to return true for userAddress
  lines:
  - 24
  - 49
  for:
  - evidence-1
  - what
- id: exec-call
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: it then calls its own address with the user address appended to the call data
  lines:
  - 24
  - 49
  for:
  - evidence-1
  - what
- id: nonce-use
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: ++nonces[userAddress];
  says: the user's nonce is incremented before that call
  lines:
  - 24
  - 49
  for:
  - what
- id: verify-header
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: function verify(
  says: verify is declared on line 62
  line: 62
  for:
  - evidence-2
- id: verify-body
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/utils/NativeMetaTransaction.sol
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: verify returns whether the signer address equals the ecrecover result; its lines 62-71 hold no other recovery
  lines:
  - 62
  - 71
  for:
  - evidence-2
  - justification
  - what
- id: msgsender-header
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/nft/DistrictRoot.sol
  has: function msgSender() internal view returns (address payable sender) {
  says: msgSender is declared on line 60
  line: 60
  for:
  - evidence-3
- id: msgsender-body
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/nft/DistrictRoot.sol
  has: if (msg.sender == address(this)) {
  says: when the caller is the contract itself, msgSender reads the address from the end of the call data; otherwise
    it is msg.sender
  lines:
  - 60
  - 72
  for:
  - evidence-3
  - what
- id: msgsender-override
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: contracts/nft/DistrictRoot.sol
  has: return msgSender();
  says: _msgSender() returns the value of msgSender()
  lines:
  - 74
  - 76
  for:
  - evidence-3
  - what
- id: direct-header
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: setApprovalForAll is declared on line 136
  line: 136
  for:
  - evidence-3
- id: direct-act
  source: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll sets the approval for _msgSender()
  line: 137
  for:
  - evidence-3
  - justification
- id: no-1271
  bytecode: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector 1626ba7e
  for:
  - what
- id: supply
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
- id: paused
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: nonce-read
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: getNonce(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 0
  says: the nonce of a throwaway signer address reads 0
  for:
  - what
- id: signed-ok
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x862a8665d0a825cc840bc25d0ec72740c06f08592a21921354f494f5e8db8f07'
  - '0x2ddf9314f713ce2c5ff99cb8dc6d3dff2e0a0e244d7476ea41a3db75472c1a78'
  - 27
  is: 0x
  says: 'a signature made by the throwaway key for its own address, with no code at it, is accepted: the call returns'
  for:
  - what
- id: stub-bad
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x862a8665d0a825cc840bc25d0ec72740c06f08592a21921354f494f5e8db8f07'
  - '0x2ddf9314f713ce2c5ff99cb8dc6d3dff2e0a0e244d7476ea41a3db75472c1a78'
  - 27
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: with code at the user address that answers the ERC-1271 magic value, a signature made by another key is
    still refused
  for:
  - what
- id: nostub-bad
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x862a8665d0a825cc840bc25d0ec72740c06f08592a21921354f494f5e8db8f07'
  - '0x2ddf9314f713ce2c5ff99cb8dc6d3dff2e0a0e244d7476ea41a3db75472c1a78'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call without that code is refused with the same message
  for:
  - what
- id: direct-ok
  call: '0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 0x
  says: 'the throwaway address calling setApprovalForAll itself is accepted: the call returns'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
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
- who: r-0x4ae7341c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A relayed call needs ecrecover to return the user; the user''s own direct
    calls stay declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both PQ-19 halves backed: ecrecover-only verify (no-1271, stub-bad/nostub-bad) and direct setApprovalForAll (direct-act/direct-ok); signed-ok shows the path live, paused false."
  claims: "f78b7f5c1eed0f19b6e8561061fe5a4463aa17fe6e68e260ca2ffa2aeead73c5"
related: []
---

## What happens

executeMetaTransaction calls the contract as userAddress once ecrecover returns userAddress. The code has no ERC-1271 selector, and a stub answering it is not asked. A valid signature returns; totalSupply() reads 0 and paused() reads false.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184#code) requires verify to return true, then calls itself with the user address appended.
- [verify](https://etherscan.io/address/0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184#code) returns whether the signer equals the ecrecover result.
- [setApprovalForAll](https://etherscan.io/address/0x4ae7341c0008d4ba02c01a39fda709a5a1c7c184#code) sets the approval for the direct caller.

## Reviewer notes

### Mechanism

exec-body and exec-call: the signed call runs with the user address appended; verify-body: the signer is compared with the ecrecover result; msgsender-body: the appended address becomes the caller; direct-act and direct-ok: the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 shows no selector in the code, and stub-bad against nostub-bad shows code answering the magic value changes nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
