---
id: token-b5a497b7-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder with real code loses the signed permit and keeps approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a497b709703ec987b6879f064b02017998de1d'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xb5a497b709703ec987b6879f064b02017998de1d#code
  copies: 13
  family: 3b82d8158e96b7f1ca240775ebeccc7c
  upgradeable: 'no'
  admin: '0xbe180c4dfe3ac63485e19426eb83b6cad9cbc929'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve instead of signing a permit before the holder's account takes real code.
evidence_level: source
checks:
- id: permit-selector
  selector: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has a permit function
  for:
  - notes
- id: permit-ecdsa
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e4600000000000000000000000042f569ccc25b855bc5bf9937f22a3ab5847f8fe70000000000000000000000001111111111111111111111111111111111111111'
  says: a permit with a made-up signature reverts naming the ECDSA-recovered signer and the owner of the call
  for:
  - notes
- id: permit-code-owner
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xb5a497b709703ec987b6879f064b02017998de1d'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000004bc41880c33fd81947eab5c83da07d2ea99c996a000000000000000000000000b5a497b709703ec987b6879f064b02017998de1d'
  says: with an owner that has code the same ECDSA check answers, so the owner's code is not asked
  for:
  - notes
- id: approve
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve works for any caller with no signature
  for:
  - notes
- id: supply-now
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: totalSupply()(uint256)
  is: '0'
  says: the supply is zero at the block
  for:
  - what
- id: supply-early
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '0'
  says: the supply was already zero at block 24,000,000
  for:
  - what
- id: owner
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  fn: owner()(address)
  is: '0xbe180c4dfe3ac63485e19426eb83b6cad9cbc929'
  says: the contract has an owner
  for:
  - what
- id: mint
  call: '0xb5a497b709703ec987b6879f064b02017998de1d'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240'
  from: '0xbe180c4dfe3ac63485e19426eb83b6cad9cbc929'
  is: 0x
  says: mint does not revert when the owner calls it
  for:
  - what
- id: permit-ecdsa-source
  source: '0xb5a497b709703ec987b6879f064b02017998de1d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with plain ECDSA and no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: permit-signer-source
  source: '0xb5a497b709703ec987b6879f064b02017998de1d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 64
  has: if (signer != owner)
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-source
  source: '0xb5a497b709703ec987b6879f064b02017998de1d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-source
  source: '0xb5a497b709703ec987b6879f064b02017998de1d'
  file: src/Token.sol
  line: 102
  has: function mint(address payable to, uint256 amount) public payable onlyOwner
  says: mint is restricted to the owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5a497b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token permit stops for holders whose accounts take real code. The token accepts a permit only if
    the ECDSA signer is the holder named in the call. A holder whose account takes real code can no longer sign
    one; approve still works, and an EIP-7702 delegation keeps working. The supply is zero, now and at block 24,000,000;
    the owner can call mint. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter:
    agree. Re-authored on the node''s current reading (code verified); refuter agreed.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with plain ECDSA and needs signer==owner (ERC20Permit.sol:61-64), no ERC-1271; approve is the direct path; checks pass."
  claims: "9219ba7f761bc2b7b2560cb2b93ff99c80389b1e20120cfe156585cc92ed518e"
related: []
---

## What happens

The token accepts a permit only if the ECDSA signer is the holder named in the call. A holder whose account takes real code can no longer sign one; approve still works, and an EIP-7702 delegation keeps working. The supply is zero, now and at block 24,000,000; the owner can call mint.

## Evidence

- [Token](https://etherscan.io/address/0xb5a497b709703ec987b6879f064b02017998de1d#code) permit recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [Token](https://etherscan.io/address/0xb5a497b709703ec987b6879f064b02017998de1d#code) approve sets an allowance for the caller directly, with no signature.

## Reviewer notes

### Mechanism

Verified source (Token on Sourcify/Blockscout), built on OpenZeppelin 5.1 ERC20Permit: permit(owner, spender, value, deadline, v, r, s) checks the deadline, recovers the signer with plain ECDSA.recover and reverts ERC2612InvalidSigner(signer, owner) unless it equals owner; no ERC-1271 call exists, so an owner with code is not asked. approve(spender, value) sets the caller's allowance directly. mint is onlyOwner. The dossier shows no call to this address in the 90 days before the block, so the token is idle; its owner (a plain account that has sent transactions) can still call mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: erc1271: permit with the token itself (an address with code) as owner gives the same ECDSA revert, so the owner's code is not asked.
- Ruled out: direct-path: approve from a fresh address returns true at the block.
- Ruled out: copies: 12 other addresses run the same code; their state was not read. The family's one replay is a transaction to another address of the family and is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
