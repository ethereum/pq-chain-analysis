---
id: fairwave-c9117367-rotate-signer-before-migrating
format: 2
title: Stored signing key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: serverAddress stops matching if its account takes real code; setServerAddress can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  name: FairWave
  code: verified
  code_url: https://etherscan.io/address/0xc91173679746087dad7c317012e004dd5ac9ed92#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace serverAddress with setServerAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 31
  has: contract FairWave is IERC20 {
  says: the contract is named FairWave
  for:
  - name
- id: decl
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 32
  has: address private serverAddress;
  says: serverAddress is the first declared state variable
  for:
  - notes
- id: recover
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  lines:
  - 245
  - 246
  has: address signer = ecrecover(h, v, r, s);
  says: buyToken recovers the signature with ecrecover and the next line requires the result to equal serverAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 246
  has: require(signer == serverAddress, "Invalid signature");
  says: the recovered address must equal serverAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  lines:
  - 129
  - 131
  has: function setServerAddress(address _newServerAddress) public onlyOwnerOrContract {
  says: setServerAddress is restricted by onlyOwnerOrContract and assigns serverAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 67
  has: require(msg.sender == owner || msg.sender == address(this), "Not the owner or contract");
  says: onlyOwnerOrContract admits the owner or the contract itself
  for:
  - action
  - evidence-2
  - justification
- id: require
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 243
  has: require(SetState() == 1, "Buying tokens function definitively disabled");
  says: buyToken requires SetState() to return 1
  for:
  - evidence-3
  - what
- id: state
  call: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  fn: SetState()(uint8)
  is: 3
  says: SetState returns 3 at the block
  for:
  - evidence-3
  - what
- id: reverts
  call: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  fn: buyToken(bytes32,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '1'
  - '27'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: Buying tokens function definitively disabled
  says: a buyToken call reverts with the contract's own message at the block
  for:
  - evidence-3
  - what
- id: signer
  storage: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  slot: '0x0'
  is: '0x0000000000000000000000007bcc11ff7dd0354fca7d09cba731247f4bdc1889'
  says: slot 0, the first declared variable, holds 0x7bcc11ff7dd0354fca7d09cba731247f4bdc1889
  for:
  - notes
- id: signercode
  code: '0x7bcc11ff7dd0354fca7d09cba731247f4bdc1889'
  is: empty
  says: the key's account holds no code
  for:
  - notes
- id: signernonce
  nonce: '0x7bcc11ff7dd0354fca7d09cba731247f4bdc1889'
  is: 0
  says: the key's account nonce reads 0
  for:
  - notes
- id: ownerslot
  storage: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  slot: '0x3'
  is: '0x0000000000000000000003ba934da6dd04640f012c05124b559705037d17f000'
  says: slot 3 holds the packed owner address 0xba934da6dd04640f012c05124b559705037d17f0 and the state byte
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xba934da6dd04640f012c05124b559705037d17f0'
  is: empty
  says: the owner's account holds no code
  for:
  - action
- id: ownernonce
  nonce: '0xba934da6dd04640f012c05124b559705037d17f0'
  is: 10
  says: the owner's account nonce reads 10
  for:
  - notes
- id: setowner
  call: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  from: '0xba934da6dd04640f012c05124b559705037d17f0'
  is: 0x
  says: called from the owner address, setServerAddress does not revert
  data: '0x47b64eb00000000000000000000000007bcc11ff7dd0354fca7d09cba731247f4bdc1889'
  for:
  - action
  - evidence-2
- id: setother
  call: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Not the owner or contract
  says: called from another address, setServerAddress reverts with the contract's own message
  data: '0x47b64eb00000000000000000000000007bcc11ff7dd0354fca7d09cba731247f4bdc1889'
  for:
  - action
  - evidence-2
- id: buy
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 242
  has: function buyToken(bytes32 h, uint amount, uint8 v, bytes32 r, bytes32 s) external payable {
  says: buyToken is the function that holds the signature check
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: reset1
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 169
  has: function setSaleDurationinDays(uint256 _newDurationInDays) external onlyOwner {
  says: setSaleDurationinDays is restricted by onlyOwner
  for:
  - notes
- id: reset2
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 170
  has: SystemState = 1;
  says: setSaleDurationinDays assigns 1 to SystemState
  for:
  - notes
- id: owndecl
  source: '0xc91173679746087dad7c317012e004dd5ac9ed92'
  file: FairWave9.sol
  line: 37
  has: address private owner;
  says: owner is declared as a state variable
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
- who: r-0xc9117367, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: card does not say the owner can reopen the sale (setSaleDurationinDays onlyOwner resets
    state to 1), so state 3 is dormancy, not closure; add that sentence with checks reset1/reset2'
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: serverAddress stops matching if its account takes real code; setServerAddress
    can replace it first.; the refuter was agree, with these remarks the reader accepted as wording or stated limits:
    wording: card does not say the owner can reopen the sale (setSaleDurationinDays onlyOwner resets state to 1),
    so state 3 is dormancy, not closure; add that sentence with checks reset1/reset2.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: buyToken lines 243-246 (SetState()==1, ecrecover == serverAddress), setServerAddress onlyOwnerOrContract (line 67), SetState 3 and the revert read at the block."
  claims: "11ad18fe6c5c8aacbebf7fae3b5dd5ee6da5682cb1c00818e2b273d8add34714"
related: []
---

## What happens

buyToken recovers its signature with ecrecover and requires the result to equal serverAddress. A serverAddress account that takes real code stops matching; setServerAddress replaces it. SetState returns 3 at the block; buyToken requires it to be 1.

## Evidence

- [buyToken](https://etherscan.io/address/0xc91173679746087dad7c317012e004dd5ac9ed92#code) recovers with ecrecover and requires the result to equal serverAddress.
- [setServerAddress](https://etherscan.io/address/0xc91173679746087dad7c317012e004dd5ac9ed92#code) is callable by the owner or the contract itself.
- [buyToken](https://etherscan.io/address/0xc91173679746087dad7c317012e004dd5ac9ed92#code) requires SetState() to return 1; it returns 3 at the block.

## Reviewer notes

### Mechanism

buy, recover, recover2: buyToken compares the recovered address with serverAddress. setter, guard: setServerAddress is restricted by onlyOwnerOrContract. setowner, setother: the call from the address in ownerslot passes and from another address reverts. signer, signercode, signernonce: the key in slot 0 holds no code and its nonce reads 0. state, require, reverts: SetState returns 3 and buyToken requires 1. reset1, reset2: setSaleDurationinDays is onlyOwner and assigns 1 to SystemState.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ownercode: the owner address holds no code, so the owner calls setServerAddress directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
