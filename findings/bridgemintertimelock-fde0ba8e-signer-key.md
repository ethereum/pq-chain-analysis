---
id: bridgemintertimelock-fde0ba8e-signer-key
format: 2
title: "GROW's bridge minter trusts two fixed keys with forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint the token; the owner can hand the token to a new minter after 48 hours."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  name: "BridgeMinterTimeLock"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe933a6555cd5a1ba4cc0902691396e91893737f4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a minter that checks post-quantum signatures and move the token's ownership to it."
evidence_level: source
checks:
- id: "gate"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [118, 119]
  has: "require(checkEncoding(approvedMessage, messageHash, hashToVerify, approver), \"Invalid signature from approver\");"
  says: "bridge() checks one signature against the approver and one against the notary"
  for: [evidence-1, what, notes]
- id: "compare"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 135
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "the recovered address is compared with the key the caller passed in"
  for: [evidence-1, what, justification, action, notes]
- id: "recover"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 176
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the address comes from the precompile, given all the gas the call has"
  for: [evidence-1, what, justification, action, notes]
- id: "mint"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  line: 122
  has: "ERC20(tokenAddress).mint(sender, bridgedAmount);"
  says: "when both signatures match it mints the bridged amount to the sender"
  for: [evidence-1, what, notes]
- id: "keys"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [14, 15]
  has: "address public immutable approver; address public immutable notary;"
  says: "the approver and the notary are immutables of this contract"
  for: [evidence-2, what, justification, notes]
- id: "ctor"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [49, 50]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written once, in the constructor"
  for: [evidence-2, what, notes]
- id: "handover"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [94, 96]
  has: "function completeTransferTokenOwnership() public onlyOwner { require(block.timestamp >= erc20OwnershipTransferInitiatedAt + TRANSFER_DELAY, \"Must wait 48 hours to confirm transfer.\"); tokenAddress.transferOwnership(erc20PendingOwner);"
  says: "the owner can move the token's ownership after 48 hours"
  for: [evidence-3, what, justification, notes]
- id: "approver-key"
  call: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "approver()(address)"
  is: "0x5cfd89fb65639896839490ec4238ed6f3ffb446a"
  says: "the approver the code compares against is 0x5cfd at the block"
  for: [what, notes]
- id: "notary-key"
  call: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "notary()(address)"
  is: "0x2c46ac56207177239b2f4d52ac7126abc1763944"
  says: "the notary the code compares against is 0x2c46 at the block"
  for: [what, notes]
- id: "no-set-approver"
  selector: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "setApprover(address)"
  absent: true
  says: "no function named setApprover is in the code"
  for: [evidence-2, what, justification, notes]
- id: "no-set-notary"
  selector: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "setNotary(address)"
  absent: true
  says: "no function named setNotary is in the code"
  for: [evidence-2, what, justification, notes]
- id: "no-update-signers"
  selector: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "updateSigners(address,address)"
  absent: true
  says: "no function named updateSigners is in the code"
  for: [evidence-2, what, justification, notes]
- id: "owner"
  call: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "owner()(address)"
  is: "0xe933a6555cd5a1ba4cc0902691396e91893737f4"
  says: "the contract's owner is 0xe933 at the block"
  for: [what, justification, notes]
- id: "owner-code"
  code: "0xe933a6555cd5a1ba4cc0902691396e91893737f4"
  is: "contract"
  says: "the owner is a contract, not a spent address"
  for: [what, justification, notes]
- id: "token-addr"
  call: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  fn: "tokenAddress()(address)"
  is: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  says: "the token it mints is 0x1223 at the block"
  for: [what, notes]
- id: "symbol"
  call: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  fn: "symbol()(string)"
  is: "GROW"
  says: "the token's symbol is GROW"
  for: [what, notes]
- id: "token-owner"
  storage: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  slot: 0
  is: "0x000000000000000000000000fde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  says: "the token's owner is this contract at the block"
  for: [evidence-3, what, notes]
- id: "token-issuer"
  storage: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  slot: 2
  is: "0x000000000000000000000012fde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  says: "the token's issuer is this contract, with decimals 18 packed beside it"
  for: [evidence-3, notes]
- id: "token-mint"
  source: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  file: "Token.sol"
  lines: [106, 108]
  has: "function mint(address to, uint256 value) external only(issuer) {"
  says: "the token mints only for the address it records as its issuer"
  for: [evidence-3, notes]
- id: "token-set-issuer"
  source: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  file: "Token.sol"
  lines: [92, 94]
  has: "function setIssuer(address newIssuer) external only(owner) {"
  says: "the token's owner names the issuer, so a new owner can name a new minter"
  for: [evidence-3, what, justification, notes]
- id: "token-transfer-ownership"
  source: "0x1223334444a7466fbf985b14e1f4edaf3883bca6"
  file: "Token.sol"
  lines: [67, 69]
  has: "function transferOwnership(address newOwner) external only(owner) {"
  says: "the token's owner can start a transfer of the token's ownership"
  for: [evidence-3, notes]
- id: "open-submit"
  source: "0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314"
  file: "contracts/bridge/BridgeMinterTimeLock.sol"
  lines: [109, 110]
  has: "external checkNonce(nonce) {"
  says: "bridge has no sender restriction"
  for: [what, notes]
- id: "recent"
  tx: "0x0a9173078a10189c98ed4412ff3b990945d45a6cf48633f8d513d6b3f814fa36"
  ok: true
  says: "a signed mint through this contract succeeded in block 26,458,492"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: gROW's bridge minter trusts two fixed keys with forgeable signatures."
  claims: "b6d20ea060835559036f822c591a81393856eb96513543d9a07b8fc8880e561c"
related:
- bridgemintertimelock-fde0ba8e-fixed-signer
---

## What happens

This contract mints GROW tokens for bridged transfers when two keys fixed at deployment, an approver and a notary, both sign with ECDSA. Any account can submit the call. A quantum attacker who derives both keys can mint up to the cap and dilute every holder.

## Evidence

- bridge() checks one signature against the approver and one against the notary before it mints ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code)).
- Both keys are written once in the constructor and no function writes them again ([BridgeMinterTimeLock.sol](https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code)).
- GROW's owner and issuer are both this contract, and this contract's owner can hand the token over after 48 hours ([GROW](https://etherscan.io/address/0x1223334444a7466fbf985b14e1f4edaf3883bca6#code)).

## Reviewer notes

### Mechanism

bridge() rebuilds a hash from the nonce, the receiver and the amount and calls checkEncoding for the approver and for the notary; each recovers with ecrecover and compares with the stored key. Then it mints. Both keys are written only in the constructor. This contract owns the token; its own owner can start a transfer of that ownership and complete it after 48 hours, and the token's new owner names a new issuer. No proxy. The signed path is live: both keys are set in the constructor and bridge is open to any account; the owner can move the token's ownership after 48 hours. Rated MEDIUM (exposure rubric, step 3): a new minter, by the owner.

### Checks

- eth_getCode at block 26,700,000: 6,882 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe933a6555cd5a1ba4cc0902691396e91893737f4
- Sourcify for 0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314: verified, name BridgeMinterTimeLock
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: both keys are checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
