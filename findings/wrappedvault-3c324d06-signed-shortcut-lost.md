---
id: wrappedvault-3c324d06-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit compares the recovered address with owner; the direct approve is declared in the same contract.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  name: WrappedVault
  code: verified
  code_url: https://etherscan.io/address/0x3c324d06c6c2729ad0da54e84665cc1386fbbb45#code
  copies: 8
  family: 9de91b957d4be55b27ddfbcd3c887484
  upgradeable: 'no'
  admin: '0x544ebd21a5d6b94615c8baf41986165096dd7d78'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: contract
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: src/WrappedVault.sol
  has: contract WrappedVault is Owned, ERC20, IWrappedVault {
  says: the contract is declared with this name
  line: 19
  for:
  - name
- id: permit-head
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function permit(
  says: the permit function is declared here
  line: 116
  for:
  - what
- id: permit-body
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: ecrecover(
  says: the whole permit function recovers the signer with ecrecover
  lines:
  - 116
  - 160
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit requires the deadline not to have passed
  line: 125
  for:
  - notes
- id: permit-compare
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: recoveredAddress == owner
  says: permit requires the recovered address to equal the owner argument
  line: 154
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance of the recovered address
  line: 156
  for:
  - notes
- id: approve-head
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function approve(
  says: the direct approve function is declared here
  line: 68
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the allowance of the caller
  line: 69
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  has: 1626ba7e
  absent: true
  says: the contract's code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: valid
  call: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1000
  - 4102444800
  - 28
  - '0x2ef5ba48221d326b1c3a7fb3239450a778414247c29575ed29fe877dada4b31b'
  - '0x6a7630f2962ee5fbd7d62e43f207a8865aa15df4f32d1a97110ce690f26b6fae'
  says: a permit signed by a throwaway key for its own address completes at the block
  is: []
  for:
  - what
- id: bad
  call: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1001
  - 4102444800
  - 28
  - '0x2ef5ba48221d326b1c3a7fb3239450a778414247c29575ed29fe877dada4b31b'
  - '0x6a7630f2962ee5fbd7d62e43f207a8865aa15df4f32d1a97110ce690f26b6fae'
  says: the same call with a changed value reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  for:
  - what
- id: bad-stub
  call: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1001
  - 4102444800
  - 28
  - '0x2ef5ba48221d326b1c3a7fb3239450a778414247c29575ed29fe877dada4b31b'
  - '0x6a7630f2962ee5fbd7d62e43f207a8865aa15df4f32d1a97110ce690f26b6fae'
  says: the same changed-value call reverts with INVALID_SIGNER when the owner address holds code that answers the
    ERC-1271 magic value
  reverts_with: INVALID_SIGNER
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: supply
  call: '0x3c324d06c6c2729ad0da54e84665cc1386fbbb45'
  fn: totalSupply()(uint256)
  is: 26286
  says: total supply reads 26286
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
- who: r-0x3c324d06, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares the recovered address with owner; the direct approve is
    declared in the same contract.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body/permit-compare show ecrecover must equal owner (ERC20.sol 116-160, 154); approve-head/approve-act show the direct twin; valid/bad/bad-stub differ in one variable each and show the signed path live at the block, with an ERC-1271-answering owner still reverting INVALID_SIGNER; no-1271 shows the selector absent. No permit/approve override in src/."
  claims: "c350c4dfea1ca706253d067ceae15d7b5c85acc066684244599c161c40ff3df9"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner argument. A valid signature passes at the block; a changed value reverts with INVALID_SIGNER, also when the owner holds code answering ERC-1271. The holder's direct approve call is declared on line 68.

## Evidence

- [permit](https://etherscan.io/address/0x3c324d06c6c2729ad0da54e84665cc1386fbbb45#code) calls ecrecover and compares the result with the owner argument.
- [approve](https://etherscan.io/address/0x3c324d06c6c2729ad0da54e84665cc1386fbbb45#code) sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-body shows ecrecover in the whole function; permit-deadline and permit-compare show its two requires; permit-act sets the allowance. valid, bad and bad-stub differ in one variable each; no-1271 shows the selector absent. approve-act is the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: bad-stub: an owner address holding code that answers the ERC-1271 magic value is not asked; the call reverts like bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
