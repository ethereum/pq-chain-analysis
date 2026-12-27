---
id: zkcore-9ec7d4f5-fixed-signer
format: 2
title: 'ZKcore depositors can''t be paid out if its fixed signers take real code'
status: candidate
severity: INFORMATIONAL
justification: 'Depositors are paid only on listed signers'' signatures; they can''t make one vouch, and no function adds a signer.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9#code
  copies: 4
  family: d74c6c23615d8707807ca97682aa930b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep every signer account free of real code, or move to a new deployment first: this signer list cannot
  be changed.'
evidence_level: bytecode
checks:
- id: name
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 857
  has: contract ZKcore is ReentrancyGuard {
  says: the verified contract is named ZKcore
  for:
  - name
- id: ctorhead
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 925
  has: constructor(address[] memory allowedSigners,
  says: the constructor takes the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 934
  has: signers[allowedSigners[i]] = true;
  says: the signer list is written here, in the constructor; no other line assigns it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigs3
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1117
  has: SignatureVerification[3] memory sigData,
  says: WithdrawETH takes three signature entries
  for:
  - what
- id: recover
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1241
  has: return ecrecover(prefixedHash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: signercheck
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1205
  has: require(isSigner(otherSigner), "Invalid signer");
  says: verifyMultiSig refuses a recovered address that is not on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: multisig
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1043
  has: require(isSigner(otherSigner), "invalid signer");
  says: sendMultiSig also requires a second signer's signature
  for:
  - what
- id: chorc0
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1004
  has: function changeOracle(address receiver, address fee) external onlyOwner {
  says: the owner can call changeOracle
  for:
  - evidence-2
- id: chorc1
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1005
  has: ORACLE = receiver;
  says: changeOracle sets the oracle
  for:
  - action
  - evidence-2
  - what
- id: chorc2
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: zk.sol
  line: 1006
  has: FEE_TAKER = fee;
  says: changeOracle sets the fee taker and ends at line 1007 without touching the signer list
  for:
  - action
  - evidence-2
  - what
- id: oraclesigner
  call: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: isSigner(address)(bool)
  args:
  - '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  is: true
  says: the oracle's address is on the signer list
  for:
  - notes
- id: oracle
  call: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: ORACLE()(address)
  is: '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  says: the stored oracle
  for:
  - notes
- id: nosetter1
  selector: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: addSigner(address)
  absent: true
  says: no addSigner function
  for:
  - notes
- id: nosetter2
  selector: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  fn: removeSigner(address)
  absent: true
  says: no removeSigner function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  line: 1119
  has: 'onlyOracle'
  says: 'only the oracle sends a withdrawal'
  for:
  - what
  - justification
  - notes
- id: deposits
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  line: 988
  has: 'UserBalance[msg.sender]'
  says: 'a deposit is credited to its sender'
  for:
  - what
  - justification
- id: emergency
  source: "0xa50ac7ee1f20d06542304b7d3c346ff407031dbd"
  file: 'zk.sol'
  lines: [1294, 1302]
  has: 'msg.sender != 0x0e8dFF3c0A7bfEb5709E4d23Fc47bE2ccD77d39B'
  says: 'one fixed address can take all ETH without a signature'
  for:
  - what
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000009ec7d4f5f0cf71b722b3ef167631f85434deb9c9"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7a686f31c1de31e3c771604e3d9c6d795771a258961e95d4853a8ecb5d4c1ab2"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000a50ac7ee1f20d06542304b7d3c346ff407031dbd"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7a686f31c1de31e3c771604e3d9c6d795771a258961e95d4853a8ecb5d4c1ab2"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, notes, what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ec7d4f5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZKcore (verified on Sourcify, zk.sol): withdrawals and signed transfers need ECDSA signatures from
    a signer list written only in the constructor (line 934) and checked at line 1205; changeOracle (lines 1004-1006)
    sets only ORACLE and FEE_TAKER, so no function can replace a signer: the issue is fixed-signer, not rotate-signer.
    Migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Holds 0 ETH; no signed operation recorded.
    The refuter agreed with the bytecode draft; verify_card then rejected it because the source is verified, and
    the card was rewritten from the verified source (code, evidence and mechanism) and resubmitted (accepted). Open
    question kept: the signers besides the oracle.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers is assigned only in the constructor loop (zk.sol:934); verifyMultiSig ecrecovers (1241) and requires isSigner (1205); changeOracle (1004-1007) sets only ORACLE and FEE_TAKER"
  claims: "6da1515e691edb0051e6fd34f6831d3bdee012b45e8b31220123da997493eb2a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers are written only in the constructor and only the oracle sends withdrawals; depositors lose, though one fixed address can take the funds"
  claims: "d458bb8c1b16afdd1be3fed77986db36e24436a06d6539807fcfa596775631c7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "8868f0fe407a2233f59e5c0f1bc6fe2c6fe5658b8fd5ee734b7ac1b9d2bbe868"
related: []
---

## What happens

Withdrawals here need three ECDSA signatures from a signer list set at deployment, and no function changes the list. If those signers' accounts take real code, depositors can't be paid and can't make a signer vouch; one emergency address could still move the deposits out. It holds no ETH.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0xa50ac7ee1f20d06542304b7d3c346ff407031dbd#code) recovers each signature with ecrecover and refuses an address not on the signer list.
- Only the [constructor](https://etherscan.io/address/0xa50ac7ee1f20d06542304b7d3c346ff407031dbd#code) writes the signer list; changeOracle lets the owner replace the oracle and fee taker, not signers.

## Reviewer notes

### Mechanism

WithdrawETH and WithdrawToken (zk.sol 1111-1165 and 1055 on) are onlyEOA and onlyOracle: the caller must have no code and be ORACLE. They check rapidCline, a signature of the caller itself, then loop over three SignatureVerification entries. Each goes through verifyMultiSig (1181-1210): recoverAddressFromSignature (1211-1242) applies the Ethereum Signed Message prefix and calls ecrecover; tryInsertSequenceId is onlySigner, so the oracle itself must also be a signer; line 1205 requires the recovered address in mapping signers. sendMultiSig (1018 on) is onlySigner and requires one more signer's signature (1043). The mapping is written only at line 934, inside the constructor's loop over allowedSigners (925-935); the only other uses read it (917, 1168). changeOracle (1004-1007) is onlyOwner and sets only ORACLE and FEE_TAKER. Under EIP-8151 a signer whose account has real code recovers to nothing and fails line 1205, and no function can add a replacement. DepositEth credits the sender (974-992), but only the oracle sends withdrawals, so a depositor loses and cannot make a signer vouch: third-party. EMG and EMGToken (1294-1314) let one fixed address take all ETH or any token without a signature, so impact stays liveness.

### Checks

- Etherscan shows source for 0x9ec7d4f5 only as a Similar Match of 0xa50ac7ee: the same code (`same-code`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verifyMultiSig has none (1181-1210).
- Ruled out: a setter for the signer list: signers[...] is assigned only at line 934, in the constructor; common setter selectors are absent from the bytecode.
- Ruled out: the oracle's own check as an EIP-8151 effect: onlyEOA (line 861) already refuses any caller with code, including an EIP-7702 delegation, and the owner can replace the oracle with changeOracle; but a new oracle is not a signer, so tryInsertSequenceId (onlySigner) would refuse it.
- Ruled out: deposits (DepositEth, DepositToken) check the depositor's own signature against msg.sender through rapidCline; a separate issue, not part of this notice.
- Ruled out: copies of this code (the family has 4 addresses) were not assessed here.

### Questions

- Which addresses besides the oracle (0xdf449abb60a6d525a2ac883a5ffda5086327496f) are on the signer list? The constructor arguments of the creation transaction show it.
- Who runs this contract? No team is named in the verified source or on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: depositors lose and cannot make the key vouch, and no direct call replaces it.
- 2026-12-27: source facts corrected (#5760).
