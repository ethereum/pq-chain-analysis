---
id: bridgemintertimelock-830930c3-signer-quorum
format: 2
title: "ELEVATE bridge mints on an approver's and a notary's ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint ELEVATE with no backing; the owner Safe can hand the token to a new minter."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  name: "BridgeMinterTimeLock"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x830930c354d654dc3c59c901bc8813c4f277f094#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the token to a new minter that checks a post-quantum signature."
evidence_level: source
checks:
- id: "gate"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [118, 119]
  has: "require(checkEncoding(approvedMessage, messageHash, hashToVerify, approver), \"Invalid signature from approver\");"
  says: "bridge() checks one signature against the approver and one against the notary"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 135
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "the recovered address is compared with the key the caller passed in"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 176
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the address comes from the precompile, given all the gas the call has"
  for:
  - evidence-1
  - what
- id: "mint"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 122
  has: "ERC20(tokenAddress).mint(sender, bridgedAmount);"
  says: "when both signatures match it mints the bridged amount to the sender"
  for:
  - evidence-1
  - what
- id: "keys"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [14, 15]
  has: "address public immutable approver; address public immutable notary;"
  says: "the approver and the notary are immutables of this contract"
  for:
  - evidence-2
  - what
- id: "ctor"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [49, 50]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written once, in the constructor"
  for:
  - evidence-2
  - what
- id: "no-set-approver"
  selector: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "setApprover(address)"
  absent: true
  says: "no function named setApprover is in the code"
  for:
  - evidence-2
- id: "no-set-notary"
  selector: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "setNotary(address)"
  absent: true
  says: "no function named setNotary is in the code"
  for:
  - evidence-2
- id: "handover"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [94, 96]
  has: "function completeTransferTokenOwnership() public onlyOwner { require(block.timestamp >= erc20OwnershipTransferInitiatedAt + TRANSFER_DELAY, \"Must wait 48 hours to confirm transfer.\"); tokenAddress.transferOwnership(erc20PendingOwner);"
  says: "the owner can move the token's ownership after 48 hours"
  for:
  - evidence-3
  - justification
  - action
- id: "token-owner"
  storage: "0x888888888887715fb9d9f84175af9e6cce46807e"
  slot: 0
  is: "0x000000000000000000000000830930c354d654dc3c59c901bc8813c4f277f094"
  says: "the token's owner is this contract"
  for:
  - evidence-3
- id: "token-issuer"
  storage: "0x888888888887715fb9d9f84175af9e6cce46807e"
  slot: 2
  is: "0x000000000000000000000008830930c354d654dc3c59c901bc8813c4f277f094"
  says: "the token's issuer is this contract, with 8 decimals packed beside it"
  for:
  - evidence-3
- id: "mint-stranger"
  call: "0x888888888887715fb9d9f84175af9e6cce46807e"
  fn: "mint(address,uint256)()"
  args: ["0x0000000000000000000000000000000000000001", 1]
  from: "0x00000000000000000000000000000000000000aa"
  reverts: true
  says: "nobody else can mint the token"
  for:
  - evidence-3
- id: "owner"
  call: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "owner()(address)"
  is: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
  says: "the contract's owner"
  for:
  - justification
  - action
- id: "owner-safe"
  call: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the owner answers with the Safe singleton's version 1.3.0"
  for:
  - justification
  - action
- id: "used"
  tx: "0x59d5684df04ff09c009a00e03fa54a000dbb45573765e4b1062008e023de455d"
  to: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  ok: true
  says: "the last bridge call, in block 26,343,710, minted to a user"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge() checks the approver's and notary's signatures through ecrecover (118-119, 176) against immutables set in the constructor, then mints; the token's owner is this contract and its owner a Safe"
  claims: "fff23d15031706629cf833260643be9188fcc6283121cff220495b9361cbd9e6"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge() checks the approver's and notary's signatures through ecrecover (118-119, 176) against immutables set in the constructor, then mints; the token's owner is this contract and its owner a Safe"
  claims: "98c49e0aff36f7633a19ae15685f68f01842ddb5d8819a2d7899e26ac8974089"
related:
- bridgemintertimelock-830930c3-fixed-signer
---

## What happens

This contract mints ELEVATE for transfers from another chain when two fixed keys, the approver's and the notary's, both sign with ECDSA. A quantum attacker who derives both can mint ELEVATE to itself, at the cost of everyone who holds it.

## Evidence

- bridge() checks one signature against the approver and one against the notary before it mints ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0x830930c354d654dc3c59c901bc8813c4f277f094#code)).
- Both keys are written once in the constructor and no function writes them again ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0x830930c354d654dc3c59c901bc8813c4f277f094#code)).
- ELEVATE's owner and issuer are both [this contract](https://etherscan.io/address/0x888888888887715fb9d9f84175af9e6cce46807e), and its owner can hand the token over after 48 hours.

## Reviewer notes

### Mechanism

bridge() (lines 109-126) rebuilds the signed hash from the nonce, the recipient and the amount, and checks one signature against the immutable approver and one against the immutable notary (lines 118-119) through ecrecover (line 176). Whoever holds the two signatures can submit them, and nothing pauses it, so the path is live. When both match it mints to the recipient (line 122). The owner can start a transfer of the token's ownership and complete it after 48 hours (lines 86-96). A sibling with other keys and another token is bridgemintertimelock-fde0ba8e-fixed-signer. All 40 bridge calls that succeeded came from one relayer account, for 10 recipients. Rated MEDIUM (exposure rubric, step 3): the owner Safe hands the token to a new minter, after a 48-hour delay.

### Checks

- eth_getCode at block 26,700,000: 6,882 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x97af5d2384855f78cad1504acab3878e1b1699f9
- Sourcify for 0x830930c354d654dc3c59c901bc8813c4f277f094: verified, name BridgeMinterTimeLock
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
