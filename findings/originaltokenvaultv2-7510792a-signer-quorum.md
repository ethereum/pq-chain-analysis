---
id: originaltokenvaultv2-7510792a-signer-quorum
format: 2
title: Celer's V2 token vault releases deposits on keys a quantum computer could forge
status: confirmed
severity: CRITICAL
justification: "Forged signer keys empty the vault; its check can't change, and users get out only on those keys' signatures."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x7510792a3b1969f9307f3845ce88e39578f2bae1"
  name: "OriginalTokenVaultV2"
  project: celer
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf380166f8490f24af32bf47d1aa217fba62b6575"
value:
  usd: 689068
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a vault that checks post-quantum signatures and move the locked tokens and users to it.
evidence_level: source
checks:
- id: recover
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 106
  has: address signer = _hash.recover(_sigs[i]);
  says: each signer's signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 100
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: the signers must hold over two thirds of the signing power
  for:
  - what
  - evidence-1
- id: reset
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 72
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the owner can only install another set of ECDSA signer addresses, after a notice period
  for:
  - action
  - justification
  - evidence-3
- id: owner
  call: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  fn: owner()(address)
  is: '0xf380166f8490f24af32bf47d1aa217fba62b6575'
  says: the cBridge's owner is 0xf380166f
  for:
  - evidence-3
  - notes
- id: docs
  ref: https://github.com/celer-network/cBridge-docs-gh/blob/0afcbb2f94b66b53312fe8cecc390fd415dd2d55/reference/contract-addresses.md
  says: Celer's own docs list this address on Ethereum mainnet
  for:
  - project

- id: verifier
  call: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  fn: sigsVerifier()(address)
  is: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  says: the vault checks signatures with the cBridge contract's signer set
  for:
  - what
  - evidence-1
- id: withdraw
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: OriginalTokenVaultV2.sol
  line: 150
  has: sigsVerifier.verifySigs(abi.encodePacked(domain, _request), _sigs, _signers, _powers);
  says: withdraw checks the signers' signatures over the withdrawal
  for:
  - what
  - evidence-2
- id: pay
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: OriginalTokenVaultV2.sol
  line: 171
  has: _sendToken(request.receiver, request.token, request.amount);
  says: withdraw then pays the signed amount to the signed receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: no-proxy
  storage: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
  - what
- id: no-exit
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 122
  has: 'revert("quorum not reached");'
  says: without two thirds of the signing power a payout request reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: notice
  call: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  fn: noticePeriod()(uint256)
  is: 604800
  says: the owner must announce a new signer set 604,800 seconds, seven days, ahead
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier, withdraw and pay show withdrawals pay after the cBridge signer check; recover and quorum show that check is ECDSA over two thirds of power"
  claims: "20e6b1a08c068a0d7a578e4c78e1c01d421685decc5f8492574ea1d78d1029ce"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: withdraw asks the immutable cBridge verifier, which recovers ECDSA signatures over two thirds of power, then pays the signed amount; the vault has no upgrade path and no other card covers it."
  claims: "de16eee6eef34b58729557663537ad796a3713aefcb79fb95c7d67688d3f4d26"
related:
- originaltokenvaultv2-7510792a-sender-gas-limits
- bridge-5427fefa-signer-quorum
---

## What happens

This vault holds tokens users lock on Ethereum to receive pegged tokens elsewhere. It pays out only when Celer's signers with over two thirds of the power sign with ECDSA. A quantum attacker who derives those keys can empty it. Nobody can change the check, and users have no other way out.

## Evidence

- The vault asks the [cBridge contract](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code), which recovers each signer's signature with ECDSA and needs over two thirds of the power.
- [withdraw](https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code) then pays the signed amount of the signed token to the signed receiver.
- The vault cannot be upgraded; the cBridge's [owner](https://etherscan.io/address/0xf380166f8490f24af32bf47d1aa217fba62b6575) can only install other ECDSA signers. Without their [signatures](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code) users have no way out.

## Reviewer notes

### Mechanism

OriginalTokenVaultV2.withdraw(_request, sigs, signers, powers) calls sigsVerifier.verifySigs (immutable, the cBridge contract 0x5427fefa), which checks the supplied set against its stored hash, recovers each signature with ECDSA and needs over two thirds of the power. The vault then records the withdrawal id, applies volume caps and a delay above a per-token threshold, and pays the token to the receiver. The signer set is the cBridge's: rotated by the current set, or reset by the cBridge owner after a notice period, always as ECDSA addresses.

### Checks

- eth_getCode at block 26,598,000: 13,534 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0xf380166f8490f24af32bf47d1aa217fba62b6575
- Sourcify/Blockscout for 0x7510792a3b1969f9307f3845ce88e39578f2bae1: verified, name OriginalTokenVaultV2
- value at block 26,598,000: 0.00 ETH + 3 priced tokens = $689,068
- Not upgradeable (header). Value: the header's $689,068 counts ETH and priced tokens; unpriced tokens are not counted.
- Separate issue on this contract: the PQ-18 card.
- Rated CRITICAL (exposure rubric, R1, the owner, 2026-12-25). Nobody can change the check: there is no upgrade, and the cBridge's owner can only install other ECDSA signers. Users get tokens back only through withdraw, which wants the same signatures, or executeDelayedTransfer, which pays only what a signed withdrawal queued. A payout those signers sign, even of the whole pool to a new contract, is an ordinary payout and not a fix.
- Run at block 26,700,000: every owner, governor and pauser function was called by its role and moved no token; a payout with no signature or one short of the quorum was refused. After seven days' notice, Celer's governance (four of its six voters) can install its own signers, and they can sign the pool out; run too.
- At block 26,700,000 the set is 12 key accounts, and the five strongest are enough.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: re-rated MEDIUM to CRITICAL for #5330 (R1, the owner, 2026-12-25; step 2: no fix can be counted on, and users can't leave without the forgeable keys).
