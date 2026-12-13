---
id: ethrescue-13449a27-7702-own-key-only
format: 2
title: EthRescue account's signed rescue stops if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x13449a27630cec11d4860ac9b9d3c47dba36fd8e"
  name: "EthRescue"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc7ec38149c572a29ac89813eda47140ac8cd969#code
  proxy_of:
  copies: 1
  family: '0x5635918452603f8714e9e5f7348cc9b7f4d397529d7a92ba2ed818db0e7048fa'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x13449a27630cec11d4860ac9b9d3c47dba36fd8e'
  is: delegation
  target: '0xdc7ec38149c572a29ac89813eda47140ac8cd969'
  says: the account's code is an EIP-7702 delegation to 0xdc7ec381
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x13449a27630cec11d4860ac9b9d3c47dba36fd8e'
  is: 693
  says: the account's nonce is 693
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13449a27630cec11d4860ac9b9d3c47dba36fd8e'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0xdc7ec38149c572a29ac89813eda47140ac8cd969'
  file: EthRescue.sol
  line: 26
  has: 'contract EthRescue is EIP712, IERC165, IERC721Receiver, IERC1155Receiver {'
  says: the verified logic is EthRescue
  for:
  - name
  - what

- id: own1
  source: '0xdc7ec38149c572a29ac89813eda47140ac8cd969'
  file: EthRescue.sol
  line: 165
  has: 'if (ECDSA.recoverCalldata(rescueRequestDigest(request), signature) != address(this)) revert InvalidSignature();'
  says: a rescue runs only on a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action

- id: own2
  source: '0xdc7ec38149c572a29ac89813eda47140ac8cd969'
  file: EthRescue.sol
  line: 159
  has: 'if (msg.sender != request.rescuer) revert NotRescuer();'
  says: only the rescuer the account signed for may submit it
  for:
  - what
  - evidence-2

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the own checks show every signed path of the verified logic compares the recovered signer with the account itself; no stored key"
  claims: "9de35fab1b68e1a06991f153fc8e5bf151f7793243d47359a17f231e7f1f658c"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rescue requires msg.sender == request.rescuer and ECDSA.recoverCalldata(digest, signature) == address(this) (EthRescue.sol _verifyRequest); no owner"
  claims: "36ece1c785eb86d745387f931f72e5dce74b30efad12dfe88862ba6fb9f2549b"
related: []
---

## What happens

This account runs EthRescue through an EIP-7702 delegation, which keeps working. Its rescue sweeps the account only on a request signed by the account's own key and sent by the rescuer it names. As real code that key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xdc7ec38149c572a29ac89813eda47140ac8cd969#code) runs a rescue only on a signature that recovers to the account itself.
- Only the [rescuer named](https://etherscan.io/address/0xdc7ec38149c572a29ac89813eda47140ac8cd969#code) in the signed request may submit it; no other key exists.
- The [account](https://etherscan.io/address/0x13449a27630cec11d4860ac9b9d3c47dba36fd8e) delegates to this logic, has nonce 693 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to EthRescue (verified). rescue(request, actions, signature) requires msg.sender to be the request's rescuer and the EIP-712 digest to recover to the account itself (lines 155-168), then runs the actions and sweeps ETH to the signed destination. No owner or stored key exists. As real code the account's key would recover nothing, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xdc7ec38149c572a29ac89813eda47140ac8cd969)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x13449a27630cec11d4860ac9b9d3c47dba36fd8e: not verified
- Sourcify/Blockscout for 0xdc7ec38149c572a29ac89813eda47140ac8cd969: verified, name EthRescue
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 1 accounts delegated to 0xdc7ec381 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
