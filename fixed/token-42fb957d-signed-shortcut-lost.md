---
id: token-42fb957d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit recovers the signer with ecrecover (line 130); the direct approve call is declared
  (line 68).
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7#code
  copies: 2
  family: 2ff4ee5ed8d842141f1cf7c0110fd68b
  upgradeable: 'no'
  admin: '0x48cc0719e3bf9561d861cb98e863fda0ceb07dbc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/Token.sol
  line: 12
  has: contract Token is ERC20, RolesAuthority {
  says: the contract declaration
  for:
  - name
- id: permit-header
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 116
  has: function permit(
  says: the signed function's header
  for:
  - notes
- id: permit-whole
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  lines:
  - 116
  - 160
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: 'the whole permit body: deadline requirement, nonce increment, recovery, comparison, allowance write'
  for:
  - notes
- id: permit-ecrecover
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  lines:
  - 116
  - 160
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - notes
- id: permit-compare
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit writes the allowance
  for:
  - evidence-1
- id: approve-header
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the direct approve is declared
  for:
  - justification
  - what
- id: approve-act
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve writes the caller's allowance
  for:
  - what
- id: no-1271-selector
  bytecode: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: totalSupply() read
  for:
  - what
- id: permit-valid
  call: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0x662af55791a176acd0888c0982d4bb2f752ff281cd29639c699cc4b88779ea17'
  - '0x195390c7db4521e00b65185c48d9a4612c9283ef349cfb08206f8ca6875d1df9'
  is: ''
  says: a signature by a throwaway key over its own permit passes
  for:
  - what
- id: permit-valid-code
  call: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0x662af55791a176acd0888c0982d4bb2f752ff281cd29639c699cc4b88779ea17'
  - '0x195390c7db4521e00b65185c48d9a4612c9283ef349cfb08206f8ca6875d1df9'
  is: ''
  override:
    '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with code at the owner address that returns the ERC-1271 magic value passes
  for:
  - notes
- id: permit-bad
  call: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x00000000000000000000000000000000000000a1'
  - 2
  - 4102444800
  - 27
  - '0x662af55791a176acd0888c0982d4bb2f752ff281cd29639c699cc4b88779ea17'
  - '0x195390c7db4521e00b65185c48d9a4612c9283ef349cfb08206f8ca6875d1df9'
  reverts_with: INVALID_SIGNER
  says: the same signature with a changed value reverts
  for:
  - notes
- id: permit-ecrecover-line
  source: '0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7'
  file: contracts/lib/solmate/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: line 130 recovers the signer with ecrecover
  for:
  - justification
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
- who: r-0x42fb957d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit recovers the signer with ecrecover (line 130); the direct
    approve call is declared (line 68).; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover line 130, comparison line 154, own checks; approve header 68 and act line 69; selector 1626ba7e absent; supply read; valid permit passes; whole-function check shows no isValidSignature call."
  claims: "c1ae35dbc665cc163e8ac3c519512dbbfaff41b4141193f3e63d56a976fa972c"
related: []
---

## What happens

Line 130 of permit recovers the signer with ECDSA; line 154 requires it to equal the owner argument. The ERC-1271 selector is absent from the code. The direct approve call is declared (line 68). A valid signature passes permit; totalSupply() reads 100000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x42fb957d1f5c0c3e11e60fc350bf1aa682ddc1a7#code) sets the allowance of the recovered address once it equals the owner argument.

## Reviewer notes

### Mechanism

permit-whole (lines 116-160) holds the deadline requirement, the nonce increment and the recovery; permit-compare is the comparison line; permit-act sets the allowance; approve-act is the direct twin's act line. permit-valid and permit-valid-code run permit with a valid signature, the second with code at the owner that returns the ERC-1271 magic value; permit-bad changes the value.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271-selector shows the selector 1626ba7e absent from the runtime code; permit-whole has no isValidSignature call (the whole function is read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
