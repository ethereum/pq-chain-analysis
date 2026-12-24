---
id: bridgemintertimelock-830930c3-fixed-signer
format: 2
title: "ELEVATE bridge mints stop if either fixed signing key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "If either key takes real code, bridge users get no tokens; they can't make it vouch, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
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
impact: liveness
unfixed: third-party
action: "Hand the token to a new minter with new keys before the approver's or the notary's account takes real code."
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
  - justification
  - what
- id: "recover"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 176
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the address comes from the precompile, given all the gas the call has"
  for:
  - evidence-1
  - justification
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
  - action
  - evidence-2
  - justification
  - what
- id: "ctor"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [49, 50]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written once, in the constructor"
  for:
  - evidence-2
  - justification
  - what
- id: "handover"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [94, 96]
  has: "function completeTransferTokenOwnership() public onlyOwner { require(block.timestamp >= erc20OwnershipTransferInitiatedAt + TRANSFER_DELAY, \"Must wait 48 hours to confirm transfer.\"); tokenAddress.transferOwnership(erc20PendingOwner);"
  says: "the owner can move the token's ownership after 48 hours"
  for:
  - action
  - evidence-3
  - what
- id: "approver-code"
  code: "0xac4e1d0e2405dccfba44b2eb87cd989fe009ee60"
  is: "empty"
  says: "the approver's account holds no code at the block"
  for:
  - what
- id: "notary-code"
  code: "0x17e31b23330d830b34518447f107135c155ff950"
  is: "empty"
  says: "the notary's account holds no code at the block"
  for:
  - what
- id: "approver-nonce"
  nonce: "0xac4e1d0e2405dccfba44b2eb87cd989fe009ee60"
  is: 0
  says: "the approver's account has never sent a transaction"
  for:
  - notes
- id: "notary-nonce"
  nonce: "0x17e31b23330d830b34518447f107135c155ff950"
  is: 0
  says: "the notary's account has never sent a transaction"
  for:
  - notes
- id: "no-set-approver"
  selector: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "setApprover(address)"
  absent: true
  says: "no function named setApprover is in the code"
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "no-set-notary"
  selector: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "setNotary(address)"
  absent: true
  says: "no function named setNotary is in the code"
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "no-update-signers"
  selector: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "updateSigners(address,address)"
  absent: true
  says: "no function named updateSigners is in the code"
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "owner-code"
  code: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
  is: "contract"
  says: "the owner is a contract, not a spent address"
  for:
  - action
  - what
- id: "owner-safe"
  call: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the owner answers with the Safe singleton's version 1.3.0"
  for:
  - notes
- id: "mint-allowed"
  call: "0x888888888887715fb9d9f84175af9e6cce46807e"
  fn: "mint(address,uint256)()"
  args: ["0x0000000000000000000000000000000000000001", 1]
  from: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  is: "0x"
  says: "a mint called from this contract succeeds at the block"
  for:
  - notes
- id: "open-submit"
  source: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [109, 110]
  has: "external checkNonce(nonce) {"
  says: "bridge has no caller check"
  for:
  - what
  - notes
- id: "approver-key"
  call: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "approver()(address)"
  is: "0xac4e1d0e2405dccfba44b2eb87cd989fe009ee60"
  says: "the approver the code compares against"
  for:
  - what
- id: "notary-key"
  call: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "notary()(address)"
  is: "0x17e31b23330d830b34518447f107135c155ff950"
  says: "the notary the code compares against"
  for:
  - what
- id: "owner"
  call: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "owner()(address)"
  is: "0x97af5d2384855f78cad1504acab3878e1b1699f9"
  says: "the contract's owner"
  for:
  - action
  - what
- id: "token-addr"
  call: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  fn: "tokenAddress()(address)"
  is: "0x888888888887715fb9d9f84175af9e6cce46807e"
  says: "the token it mints"
  for:
  - what
- id: "symbol"
  call: "0x888888888887715fb9d9f84175af9e6cce46807e"
  fn: "symbol()(string)"
  is: "ELEVATE"
  says: "the token's symbol is ELEVATE"
  for:
  - what
- id: "token-owner"
  storage: "0x888888888887715fb9d9f84175af9e6cce46807e"
  slot: 0
  is: "0x000000000000000000000000830930c354d654dc3c59c901bc8813c4f277f094"
  says: "the token's owner is this contract"
  for:
  - evidence-3
  - what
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
- id: "used"
  tx: "0x59d5684df04ff09c009a00e03fa54a000dbb45573765e4b1062008e023de455d"
  to: "0x830930c354d654dc3c59c901bc8813c4f277f094"
  ok: true
  says: "the last bridge call, in block 26,343,710, minted to a user"
  for:
  - notes
  - evidence-1
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c2-fb3d-764f-b11f-9652b1492d93, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: approver and notary are immutables set in the constructor (lines 14-15, 49-50), bridge() checks both before it mints (118-123); the cited call recovered both keys"
  claims: "41a3e7411c40d621bcab226f88f7046ae363a13bb0e733526a76bed818183792"
related: []
---

## What happens

This bridge mints ELEVATE for bridged transfers when its approver and its notary, both fixed at deployment, sign. If either account takes real code, users get no tokens for what they bridged and cannot make the key vouch. No function replaces a key; the owner can move the token to a new minter.

## Evidence

- bridge() checks one signature against the approver and one against the notary before it mints ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0x830930c354d654dc3c59c901bc8813c4f277f094#code)).
- Both keys are written once in the constructor and no function writes them again ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0x830930c354d654dc3c59c901bc8813c4f277f094#code)).
- ELEVATE's owner and issuer are both [this contract](https://etherscan.io/address/0x888888888887715fb9d9f84175af9e6cce46807e), and its owner can hand the token over after 48 hours.

## Reviewer notes

### Mechanism

bridge() (lines 109-126) rebuilds the signed hash from the nonce, the recipient and the amount, and checks one signature against the immutable approver and one against the immutable notary (lines 118-119) through ecrecover (line 176). It has no caller check. When both match it mints to the recipient (line 122). The owner can start a transfer of the token's ownership and complete it after 48 hours (lines 86-96). A sibling with other keys and another token is bridgemintertimelock-fde0ba8e-fixed-signer. All 40 bridge calls that succeeded came from one relayer account, for 10 recipients. Under the amended text the submitter cannot make a key vouch: unfixed third-party (patterns.md PQ-17).

### Checks

- eth_getCode at block 26,690,000: 6,882 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x97af5d2384855f78cad1504acab3878e1b1699f9
- Sourcify for 0x830930c354d654dc3c59c901bc8813c4f277f094: verified, name BridgeMinterTimeLock
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: the code compares the recovered address with the key and never calls the key's account.
- Ruled out: a setter: setApprover, setNotary and updateSigners are absent, and both keys are immutables.
- Ruled out: a covered caller gate: any account can send bridge(), so the relayer's role is not a gate the code enforces.
- Ruled out: a closed path: the token still accepts a mint from this contract at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed by a second reader.
