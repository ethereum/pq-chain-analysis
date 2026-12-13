---
id: contract-841c675a-fixed-signer
format: 2
title: This CoW-Euler inbox's signed orders stop if its owner's key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the beneficiary key takes real code; it can still pre-sign orders by a direct setPreSignature call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x841c675a7d8861f659b2f25e4daac5fb18d9438b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Once the beneficiary's account takes real code, approve this inbox's orders with setPreSignature instead of a signature.
evidence_level: source
checks:
- id: ben
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  fn: BENEFICIARY()(address)
  is: "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  says: BENEFICIARY() is 0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad
  for:
  - what
  - whose
  - evidence-1
- id: op
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  fn: OPERATOR()(address)
  is: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: OPERATOR() is 0xa18c...a54b
  for:
  - what
- id: wrapper
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: CowEvcClosePositionWrapper.sol
  line: 30
  has: contract CowEvcClosePositionWrapper is CowEvcBaseWrapper, InboxFactory {
  says: the operator is CoW Protocol's verified Euler close-position wrapper, an inbox factory
  for:
  - what
- id: settle
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  fn: SETTLEMENT()(address)
  is: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  says: SETTLEMENT() is the CoW Protocol settlement contract
  for:
  - what
- id: sel1271
  selector: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  fn: isValidSignature(bytes32,bytes)
  says: the inbox answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: prec
  bytecode: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  has: 6040830152606082015282805260015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  has: 7f0000000000000000000000005d81d3051ddd4e929c76bc572d4f1586c7b752ad90911614
  says: the recovered address is compared with the immutable beneficiary
  for:
  - what
  - evidence-1
  - justification
  - action
- id: direct-ok
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000005d81d3051ddd4e929c76bc572d4f1586c7b752ad0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  is: "0x"
  says: callTransfer runs for the beneficiary (a zero USDC transfer to itself)
  for:
  - whose
  - notes
- id: direct-no
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000005d81d3051ddd4e929c76bc572d4f1586c7b752ad0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x8e4a23d6"
  says: callTransfer reverts with Unauthorized for another caller
  for:
  - notes
- id: ben-code
  code: "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  is: empty
  says: the beneficiary's account has no code
  for:
  - evidence-2
  - action
- id: ben-nonce
  nonce: "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  is: 5389
  says: the beneficiary has sent 5,389 transactions
  for:
  - evidence-2
- id: factory
  call: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  fn: getInboxAddressAndDomainSeparator(address,address)(address,bytes32)
  args:
  - "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  - "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ac"
  is:
  - "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  - "0x6258e327f5c1cb324dab4594330fdab4ff079e00517518a2472b670ff2668988"
  says: the verified factory computes this inbox's address from its Inbox code, the beneficiary and a subaccount
  for:
  - what
  - evidence-1
- id: src-sig
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: Inbox.sol
  line: 130
  has: require(signer == BENEFICIARY, Unauthorized(signer));
  says: isValidSignature requires the recovered signer to be BENEFICIARY
  for:
  - what
  - evidence-1
  - justification
- id: src-presign
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: Inbox.sol
  line: 139
  has: require(msg.sender == BENEFICIARY, Unauthorized(msg.sender));
  says: setPreSignature requires the caller to be BENEFICIARY
  for:
  - justification
  - action
  - evidence-2
- id: presign-ok
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000000841c675a7d8861f659b2f25e4daac5fb18d9438bffffffff0000000000000000"
  from: "0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad"
  is: "0x"
  says: setPreSignature runs for the beneficiary (pre-signing an order of this inbox on CoW settlement)
  for:
  - justification
  - action
  - evidence-2
- id: presign-no
  call: "0x841c675a7d8861f659b2f25e4daac5fb18d9438b"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000000841c675a7d8861f659b2f25e4daac5fb18d9438bffffffff0000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x8e4a23d6"
  says: setPreSignature reverts with Unauthorized for another caller
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature needs the fixed beneficiary (Inbox.sol:130); setPreSignature (Inbox.sol:139) runs for it on the node; the factory computes this address"
  claims: "022b7e2cd9f00fbd1f48c8f09cbcc917c30004d2d87408971ea09fe54838d1fd"
related: []
---

## What happens

This inbox holds one user's funds for CoW Protocol's Euler close-position wrapper. It accepts a CoW order signed by its beneficiary, an ECDSA key fixed in its code, or one the beneficiary pre-signs by a direct call. If that key's account takes real code, only the signed way stops.

## Evidence

- The inbox runs the [verified Inbox code](https://sourcify.dev/server/repo-ui/1/0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b) of its factory: isValidSignature requires the recovered signer to be the fixed beneficiary 0x5d81...52ad.
- setPreSignature, the direct way to approve an order, runs for that [key](https://etherscan.io/address/0x5d81d3051ddd4e929c76bc572d4f1586c7b752ad) and reverts for others; the key has sent 5,389 transactions and is not real code.

## Reviewer notes

### Mechanism

A 3,079-byte inbox, deployed by CREATE2 from the verified factory's Inbox code (getInboxAddressAndDomainSeparator(beneficiary, 0x5d81d3051ddd4e929c76bc572d4f1586c7b752ac) returns this address), with immutables OPERATOR (the verified CowEvcClosePositionWrapper 0xa18c...a54b, an inbox factory), BENEFICIARY and SETTLEMENT (CoW 0x9008...ab41), plus the inbox and settlement domain separators. isValidSignature (0x1626ba7e) checks the order against the digest, recovers the signer through the precompile with all remaining gas and compares it with BENEFICIARY (PUSH32, SWAP1, SWAP2, AND, EQ). callTransfer and the other call functions (callApprove, callVaultRepay, setPreSignature) are gated by CALLER; callTransfer runs for BENEFICIARY and reverts Unauthorized (0x8e4a23d6) for others, so the beneficiary moves the inbox's tokens without a signature. setPreSignature (Inbox.sol line 139) lets the beneficiary pre-sign an order of the inbox on CoW settlement, the direct twin of the signed order (the source's second flow). The beneficiary has no setter: replacing it needs a new inbox.

### Checks

- eth_getCode at block 26,590,000: 3,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x841c675a7d8861f659b2f25e4daac5fb18d9438b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the beneficiary's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: pattern PQ-17 to PQ-19 on review: the beneficiary can pre-sign the same orders by a direct setPreSignature call (patterns.md, choosing step 3); evidence tied to the factory's verified Inbox source.
