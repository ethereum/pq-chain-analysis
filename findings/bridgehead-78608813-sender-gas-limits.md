---
id: bridgehead-78608813-sender-gas-limits
format: 2
title: Bridge exits sent with today's tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real exit reverts under EIP-8151 as sent; its fix is the sender's gas limit, a simple update.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78608813de5852bbec6a07116026b369ebe18c47'
  name: BridgeHead
  code: verified
  code_url: https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Re-estimate the gas limit of processExitData transactions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: tx
  tx: '0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d'
  to: '0x78608813de5852bbec6a07116026b369ebe18c47'
  ok: true
  says: a real processExitData call sent straight to this address succeeded on chain
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d'
  run: today
  ok: true
  says: the fork engine reproduces the exit's success today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d'
  run: eip8151
  ok: false
  says: the same exit, with its own gas limit, reverts under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d'
  run: eip8151_signer_delegated
  ok: false
  says: it reverts even with the signer as a delegation, so the signer is not the cause
  for:
  - justification
  - what
- id: recover
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1868
  has: address signer = ECDSA.recover(hash, _signatures[i]);
  says: processExitData recovers each signature with ECDSA
  for:
  - evidence-1
  - what
- id: allowed
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1869
  has: require(allowedSigner[signer]
  says: the recovered address must be an allowed signer
  for:
  - what
- id: payload
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1878
  has: address(this).functionCall(_payload);
  says: after the signatures pass, the exit runs as a call to itself
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 432
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which forwards all remaining gas; no gas amount is set
  for:
  - action
  - justification
- id: minsig
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: minSignatures()(uint256)
  is: '1'
  says: one signature is enough at the block
  for:
  - what
- id: signer-on
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: allowedSigner(address)(bool)
  args:
  - '0xa09f50ad96197214153a338171af959504f8cb6e'
  is: 'true'
  says: the signer recovered in the lead exit is allowed at the block
  for:
  - what
- id: signer-code
  code: '0xa09f50ad96197214153a338171af959504f8cb6e'
  is: empty
  says: the signer has no code, so EIP-8151 still recovers it
  for:
  - what
- id: exit-on
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: exitEnabled()(bool)
  is: 'true'
  says: exits are enabled at the block
  for:
  - what
- id: exit-src
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1811
  has: return minSignatures > 0 && bridgeData.getAddress("tokenHolder") != address(0x0);
  says: exits need a signature count above zero and a token holder
  for:
  - what
- id: setter
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines:
  - 1749
  - 1752
  has: onlyBridgeControl
  says: setAllowedSigners sets or clears signers and only the control key may call it
  for:
  - what
- id: direct
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1681
  has: require(msg.sender == address(this) || msg.sender == bridgeData.getAddress("bridgeControl"),
  says: the exit functions accept the contract itself or the control key directly
  for:
  - what
- id: control
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: bridgeControl()(address)
  is: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  says: the control key is this account
  for:
  - what
- id: ctrl-eoa
  code: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  is: empty
  says: the control key is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78608813, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''its fix is the sender''s gas limit'' has no eip8151_more_gas run behind it (dossier
    has only today/eip8151/signer_code/signer_delegated); move it to Questions until a more-gas run passes; action:
    re-estimating gas is a fix only if a more-gas replay succeeds; no run shows that, so it should stay a question;
    cold read: the card never says whose tokens an exit releases (users'' bridged NFTs held by the token holder),
    so a reader cannot tell whose money is at stake'
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Bridgehead: a real exit (about 5,900 gas to spare) succeeds today and reverts under EIP-8151 in the
    published replay record, also with the signer delegated; the code fixes no gas amount. LOW PQ-18 candidate;
    exits live. The refuter objected that no more-gas run backs the fix by the sender''s limit; resolved as review/AUTHOR.md
    asks: the card says that rests on the recovery forwarding all gas, and the missing more-gas run is its open
    question, which keeps it a candidate.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processExitData (BridgeHead.sol:1852-1879) recovers via plain ecrecover with all gas forwarded; the exit replays ok today, fails under EIP-8151 with a codeless signer; exits enabled at block"
  claims: "c7827aae9eb77ac7717763a21b1d87a3af5758c1d4807acee757e02054ffd81e"
related: [bridgehead-78608813-rotate-signer-before-migrating]
---

## What happens

The bridge head releases a bridged token when an allowed signer's ECDSA signature approves the exit. Exits are open at the block. Its control key can change signers and can exit tokens itself. A real exit reverts under EIP-8151 with the gas limit its sender set.

## Evidence

- [processExitData](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) recovers each signature with ECDSA, then runs the exit as a call to itself.
- [An exit](https://etherscan.io/tx/0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d) that succeeded on chain reverts when replayed under EIP-8151 as sent.

## Reviewer notes

### Mechanism

processExitData (lines 1852-1879), behind requireExitEnabled (minSignatures > 0 and a token holder set, lines 1807-1812; true at the block), checks expiry and count, then per signature ECDSA.recover (line 1868) must give an allowedSigner (line 1869) in ascending order with an unused nonce; it then calls itself with the payload (line 1878), e.g. exitERC721. OZ ECDSA reaches the ecrecover builtin (line 432), which forwards all remaining gas, so the contract fixes no gas amount. The lead exit's signer has no code, so it still recovers under EIP-8151, and the run with the signer delegated reverts too: the failure is not the signer. bridgeControl (an account without code) can set signers and minSignatures (lines 1717-1758) and call exitERC721/exitERC1155Batch directly (onlySelfOrBC, line 1681).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, which forwards all remaining gas (line 432).
- Ruled out: a signer refused under EIP-8151: the lead's signer has no code, and the delegated-signer run fails the same way.
- Ruled out: a closed path: exitEnabled() is true at the block and one signature is enough.
- Ruled out: the migration notice on the signers (ECDSA only, replaceable by the control key): a separate card on this contract, linked in related; the eip8151_signer_code run reverts early, as that notice expects.
- Ruled out: holdings: not claimed on the card.

### Questions

- No replay with more gas (eip8151_more_gas) is recorded for transaction 0x26e49c7bb86cceb39c6723ba9b5165ef9c3edf67ed48582d50ba24cf7428a45d; that a higher gas limit makes the exit pass, and by how much, rests on the code forwarding all remaining gas to the recovery, not on a run. Can the reader run and publish eip8151_more_gas for it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
