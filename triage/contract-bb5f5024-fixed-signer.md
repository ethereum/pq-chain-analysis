---
id: contract-bb5f5024-fixed-signer
format: 2
title: ZKcore depositors can't be paid out if its fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: Depositors are paid only on listed signers' signatures; they can't make one vouch, and no function adds a
  signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Keep every signer account free of real code, or move to a new deployment first: this signer list cannot be changed.'
evidence_level: source
checks:
- id: name
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 857
  has: contract ZKcore is ReentrancyGuard {
  says: the verified contract is named ZKcore
  for:
  - notes
- id: ctorhead
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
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
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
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
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1117
  has: SignatureVerification[3] memory sigData,
  says: WithdrawETH takes three signature entries
  for:
  - what
- id: recover
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1241
  has: return ecrecover(prefixedHash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: signercheck
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1205
  has: require(isSigner(otherSigner), "Invalid signer");
  says: verifyMultiSig refuses a recovered address that is not on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: multisig
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1043
  has: require(isSigner(otherSigner), "invalid signer");
  says: sendMultiSig also requires a second signer's signature
  for:
  - what
- id: chorc0
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1004
  has: function changeOracle(address receiver, address fee) external onlyOwner {
  says: the owner can call changeOracle
  for:
  - evidence-2
- id: chorc1
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1005
  has: ORACLE = receiver;
  says: changeOracle sets the oracle
  for:
  - action
  - evidence-2
  - what
- id: chorc2
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1006
  has: FEE_TAKER = fee;
  says: changeOracle sets the fee taker and ends at line 1007 without touching the signer list
  for:
  - action
  - evidence-2
  - what
- id: oraclesigner
  call: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  fn: isSigner(address)(bool)
  args:
  - '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  is: true
  says: the oracle's address is on the signer list
  for:
  - notes
- id: oracle
  call: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  fn: ORACLE()(address)
  is: '0xdf449abb60a6d525a2ac883a5ffda5086327496f'
  says: the stored oracle
  for:
  - notes
- id: nosetter1
  selector: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  fn: addSigner(address)
  absent: true
  says: no addSigner function
  for:
  - notes
- id: nosetter2
  selector: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  fn: removeSigner(address)
  absent: true
  says: no removeSigner function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  is: 3353858950107667
  says: the contract holds 0.0034 ETH
  for:
  - what
- id: who-sends
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 1119
  has: onlyOracle
  says: only the oracle sends a withdrawal
  for:
  - what
  - justification
  - notes
- id: deposits
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  line: 988
  has: UserBalance[msg.sender]
  says: a deposit is credited to its sender
  for:
  - what
  - justification
- id: emergency
  source: '0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9'
  file: zk.sol
  lines:
  - 1294
  - 1302
  has: msg.sender != 0x0e8dFF3c0A7bfEb5709E4d23Fc47bE2ccD77d39B
  says: one fixed address can take all ETH without a signature
  for:
  - what
  - notes
- id: same-code
  bytecode: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  has: '509291505056fea264697066735822122001941e0aad4c81d8f2e27b45ecf8a5916e4e420b0ffebbdec2e955f6141ab10864736f6c634300081f0033'
  says: the copy runs the runtime code of the verified ZKcore at 0x9ec7d4f5, the code of the card zkcore-9ec7d4f5-fixed-signer
  for:
  - evidence-1
  - evidence-2
  - what
- id: same-size
  code: '0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87'
  is: contract
  bytes: 21176
  says: the copy's runtime code has the verified contract's length
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- zkcore-9ec7d4f5-fixed-signer
---

## What happens

Withdrawals here need three ECDSA signatures from a signer list set at deployment, and no function changes the list. If those signers' accounts take real code, depositors can't be paid and can't make a signer vouch; one emergency address could still move the deposits out. It holds 0.0034 ETH.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9#code) recovers each signature with ecrecover and refuses an address not on the signer list.
- Only the [constructor](https://etherscan.io/address/0x9ec7d4f5f0cf71b722b3ef167631f85434deb9c9#code) writes the signer list; changeOracle lets the owner replace the oracle and fee taker, not signers.

## Reviewer notes

### Mechanism

Same code as the card zkcore-9ec7d4f5-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: eth 3353858950107667.

### Checks

- eth_getCode at block 26,690,000: 21,176 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xbb5f5024ceeac1ef2a35de119f26a0f890cb1f87: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $5

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of zkcore-9ec7d4f5-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
