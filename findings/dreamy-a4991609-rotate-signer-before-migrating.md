---
id: dreamy-a4991609-rotate-signer-before-migrating
format: 2
title: Dreamy whitelist mints stop if a signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; the operator can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  name: Dreamy
  code: verified
  code_url: https://etherscan.io/address/0xa4991609c508b6d4fb7156426db0bd49fe298bd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2af0bf61d0af2c59865ad70a0d69332f374f6b08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 88
impact: liveness
action: Set new keys with setWhitelistSigningKey and setOgSigningKey before moving either signing key's account
  to real code.
evidence_level: source
checks:
- id: wlmint
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/Dreamy.sol
  line: 193
  has: require(isWhiteListed(signature), "Not whitelisted.");
  says: the whitelist mint requires a valid whitelist signature
  for:
  - evidence-1
  - what
- id: ogmint
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/Dreamy.sol
  line: 129
  has: require(isOG(signature), "Not OG whitelisted.");
  says: the OG mint requires a valid OG signature
  for:
  - evidence-1
  - what
- id: wl
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/RequestSigning.sol
  line: 69
  has: return getEIP712RecoverAddress(signature) == whitelistKey;
  says: the recovered signer must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: og
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/RequestSigning.sol
  line: 74
  has: return getEIP712RecoverAddress(signature) == ogKey;
  says: the recovered signer must equal the stored OG key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/RequestSigning.sol
  line: 98
  has: return digest.recover(signature);
  says: the signer is recovered with ECDSA, with no other scheme
  for:
  - evidence-1
  - what
- id: setwl
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/RequestSigning.sol
  lines:
  - 50
  - 56
  has: whitelistKey = newSigningKey;
  says: the operator can replace the whitelist key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setog
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/RequestSigning.sol
  lines:
  - 58
  - 61
  has: ogKey = newSigningKey;
  says: the operator can replace the OG key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyop
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/Roles.sol
  line: 19
  has: msg.sender == operatorAddress,
  says: operator-only functions check the stored operator address
  for:
  - evidence-2
  - what
- id: operator
  call: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  fn: operatorAddress()(address)
  is: '0x30dfc61718d01ea27cbedcca1c7097f94e33c9a2'
  says: the operator at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opnonce
  nonce: '0x30dfc61718d01ea27cbedcca1c7097f94e33c9a2'
  is: 15
  says: the operator is an account that has sent transactions, so it is presumed live
  for:
  - justification
  - what
- id: state
  call: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  fn: getStateName()(string)
  is: PrivateSaleEndSoldOut
  says: the private sale is sold out at the block
  for:
  - evidence-2
  - what
- id: soldout
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/BlockbasedSale.sol
  line: 329
  has: return totalPrivateSaleMinted() == privateSaleCapped;
  says: sold out means the private mints equal the cap, which a setter can raise
  for:
  - what
- id: capcheck
  call: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  fn: privateSaleCapped()(uint256)
  is: 5355
  says: the private sale cap at the block
  for:
  - what
- id: setcap
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/BlockbasedSale.sol
  lines:
  - 205
  - 208
  has: privateSaleCapped = cap;
  says: the operator can raise the private sale cap
  for:
  - evidence-2
  - what
- id: setblocks
  source: '0xa4991609c508b6d4fb7156426db0bd49fe298bd8'
  file: contracts/lib/BlockbasedSale.sol
  lines:
  - 123
  - 132
  has: privateSale = _privateSale;
  says: the operator can set new private sale blocks
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4991609, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dreamy (verified): whitelist and OG mints need an ECDSA signature from the stored whitelistKey
    or ogKey (both set, no code), no ERC-1271. Dormant, not closed: the private sale is sold out and its window
    ended, but the live operator can reopen it with setPrivateSaleCap and setPrivateSaleBlocks (5,555 of 7,777 minted).
    PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhiteListed/isOG compare only ECDSA-recovered signer with operator-settable keys (RequestSigning.sol 50-74); sold-out private sale reopenable via setPrivateSaleCap/Blocks by live EOA operator"
  claims: "158a52f4570e57b9e0148764e8922bae3d82ddb4b079e88f268f3533a5296f73"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: both mints recover ECDSA against operator-settable keys, and the sold-out private sale reopens by cap and window setters"
  claims: "158a52f4570e57b9e0148764e8922bae3d82ddb4b079e88f268f3533a5296f73"
related: []
---

## What happens

Whitelist and OG mints need an ECDSA signature from one of two stored keys, which the operator can replace. The private sale is sold out, but the operator can reopen it by raising its cap and its sale window. A key whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xa4991609c508b6d4fb7156426db0bd49fe298bd8#code) compares the ECDSA-recovered signer with whitelistKey or ogKey; the operator replaces them by setter.
- The sale state is PrivateSaleEndSoldOut; the [operator](https://etherscan.io/address/0x30dfc61718d01ea27cbedcca1c7097f94e33c9a2) can call setPrivateSaleCap and setPrivateSaleBlocks.

## Reviewer notes

### Mechanism

mintToken in the PrivateSaleDuring state requires isWhiteListed(signature) (Dreamy.sol line 193) and mintOg requires isOG(signature) (line 129). Both recover the EIP-712 digest of Minter(msg.sender) with OpenZeppelin 4.8 ECDSA.recover (RequestSigning.sol line 98), which reverts on a zero result, and compare it with the stored whitelistKey or ogKey (lines 69, 74). setWhitelistSigningKey and setOgSigningKey (lines 50, 58) replace the keys, onlyOperator (Roles.sol line 19); the owner sets the operator. At block 26,438,999 salePhase is Private and totalWLMinted + totalOGMinted equals privateSaleCapped (5,355), so getState returns PrivateSaleEndSoldOut (BlockbasedSale.sol lines 425-427) and both signed mints revert on the state check. The operator (an EOA with nonce 15) can raise the cap with setPrivateSaleCap (line 205) and move the window with setPrivateSaleBlocks (line 123), which reopens the signed path: dormant, not closed. Both signing keys are EOAs with no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: RequestSigning has none, it compares only the ECDSA-recovered address (lines 63-75).
- Ruled out: a path closed for good: the sale is sold out at the block, but the live operator can reopen it with setPrivateSaleCap and setPrivateSaleBlocks.
- Ruled out: a rated issue that breaks by itself: recovery goes through ECDSA.recover with all gas forwarded; the dossier lists no replays and no recoveries in the study's window.
- Ruled out: a signature rechecked later (PQ-15): a buyer's whitelist signature is only used to mint in the same call; nothing has been acted on before the check.
- Ruled out: a direct path for whitelisted buyers without a signature: the public sale and Dutch auction mints need none, but the private sale has no other route; the operator's airdrop mints from the reserve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
