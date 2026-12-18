---
id: valentinepasscontract-c156ee57-signed-shortcut-lost
format: 2
title: Meta-transaction signatures are recovered with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: The signed path recovers the signer with ecrecover; the holder's direct setApprovalForAll is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  name: ValentinePassContract
  code: verified
  code_url: https://etherscan.io/address/0xc156ee57c7b3167b7622178991adafc85056eb48#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf328ea4510bbc085c1267134980c5f35f2c1ace9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: exec-header
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 407
  has: function executeMetaTransaction(
  says: executeMetaTransaction is declared
  for:
  - what
- id: verify-header
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 463
  has: function verify(
  says: verify is declared
  for:
  - evidence-1
- id: verify-ecrecover
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  lines:
  - 463
  - 479
  has: ecrecover(
  says: the whole verify function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 472
  has: signer ==
  says: the given signer is compared with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 435
  has: address(this).call(
  says: the wrapped call goes to the contract's own address
  for:
  - what
- id: append-user
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 436
  has: abi.encodePacked(functionSignature, userAddress)
  says: the user address is appended to the call data
  for:
  - what
- id: msgsender
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  lines:
  - 1842
  - 1843
  has: return ContextMixin.msgSender();
  says: _msgSender is overridden to read the appended address
  for:
  - what
- id: direct-header
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 1303
  has: function setApprovalForAll(address operator, bool approved)
  says: setApprovalForAll is declared
  for:
  - evidence-2
  - justification
- id: direct-act
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 1306
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the operator under _msgSender()
  for:
  - evidence-2
  - justification
- id: noerc1271
  bytecode: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector bytes
  for:
  - notes
- id: nosel1271
  selector: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the isValidSignature selector is absent
  for:
  - notes
- id: valid-sig
  call: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  - '0x337d9dd9c766535f074f70eb5d2cd89f372a7d6560d802d4295014c9ab152af6'
  - '0x100e20abb47eaa2005bc4bf69587f928ef992a480a32c69e9e8d07de1b94f4f1'
  - 28
  is: 0x
  says: a signature from a throwaway key over setApprovalForAll(0xaa..., true) returns
  for:
  - what
- id: changed-call
  call: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001'
  - '0x337d9dd9c766535f074f70eb5d2cd89f372a7d6560d802d4295014c9ab152af6'
  - '0x100e20abb47eaa2005bc4bf69587f928ef992a480a32c69e9e8d07de1b94f4f1'
  - 28
  reverts_with: Signer and signature do not match
  says: the same signature with a different operator reverts
  for:
  - what
- id: exec-body
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  lines:
  - 407
  - 441
  has: require(success, "Function call not successful");
  says: 'the whole executeMetaTransaction body: a nonce increment, the self-call and a success require'
  for:
  - what
- id: msgsender-body
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  lines:
  - 126
  - 141
  has: if (msg.sender == address(this)) {
  says: msgSender branches on the caller being the contract itself, extracts the last 20 bytes of the call data
    into sender, else returns msg.sender
  for:
  - what
- id: msgsender-extract
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  lines:
  - 132
  - 135
  has: sender:= and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: the sender is the lower 20 bytes of the last word of the call data
  for:
  - what
- id: msgsender-else
  source: '0xc156ee57c7b3167b7622178991adafc85056eb48'
  file: ValentinePassContract.sol
  line: 138
  has: sender = payable(msg.sender);
  says: otherwise the sender is msg.sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xc156ee57, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers the signer with ecrecover; the holder''s direct
    setApprovalForAll is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (ValentinePassContract.sol:407) requires verify (463-479), which compares signer == ecrecover; the self-call runs setApprovalForAll (1303-1306), also directly callable."
  claims: "b73c6d9501b69fcd49c99833e19fa6ad92f90a214da668248a6a34f44ead4bd7"
related: []
---

## What happens

executeMetaTransaction recovers the signer with ecrecover and compares it with the given user. The call then runs from the contract itself with that user appended, read back as _msgSender. A throwaway key's signature returns; a changed call reverts.

## Evidence

- [verify](https://etherscan.io/address/0xc156ee57c7b3167b7622178991adafc85056eb48#code) compares the given signer with ecrecover.
- [setApprovalForAll](https://etherscan.io/address/0xc156ee57c7b3167b7622178991adafc85056eb48#code) records the operator under _msgSender().

## Reviewer notes

### Mechanism

exec-header, verify-header, verify-ecrecover and compare show the signed path; self-call, append-user and msgsender show the act reaching the direct twin (direct-header, direct-act) as the appended user; valid-sig and changed-call show it runs for a throwaway key's signature and reverts for a changed call. exec-body reads the whole signed function, whose guards are the signature requirement, the nonce increment and the success requirement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: noerc1271 and nosel1271 read the runtime code for the selector and find it absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
