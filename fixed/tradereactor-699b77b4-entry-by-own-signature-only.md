---
id: tradereactor-699b77b4-entry-by-own-signature-only
format: 2
title: TradeReactor stops accepting orders from accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: An order needs its owner's ECDSA signature, so an account with real code cannot trade here; nothing
  it holds is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  name: TradeReactor
  label: 'deployed by Aktionariat: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x699b77b40bef9eba25c39b480c20c38cf7abad81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Tell traders to settle their orders before moving their accounts to real code; an EIP-7702 delegation still
  trades.
evidence_level: executed
checks:
- id: code
  code: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  is: contract
  bytes: 4640
  says: this address runs 4,640 bytes of contract code at the block
  for:
  - notes
- id: recover
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/IntentVerifier.sol
  line: 46
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: an order's signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/IntentVerifier.sol
  line: 49
  has: if (recoveredAddress != intent.owner) revert InvalidSigner();
  says: a signature that recovers to any other address is refused
  for:
  - evidence-1
  - justification
  - what
- id: signal
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/TradeReactor.sol
  lines:
  - 58
  - 60
  has: verify(intent, signature);
  says: signalling an order checks the owner's signature
  for:
  - what
- id: process
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/TradeReactor.sol
  lines:
  - 118
  - 120
  has: verify(buyerIntent, buyerSig);
  says: a trade checks both owners' signatures before it moves any token
  for:
  - evidence-3
  - what
- id: transfers
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/TradeReactor.sol
  lines:
  - 132
  - 138
  has: IERC20(sellerIntent.tokenOut).safeTransferFrom(sellerIntent.owner, address(this), tradedTokens);
  says: the traded tokens are pulled from the owners in the same call that pays them out
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for an account with code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 check either
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/TradeReactor.sol
  lines:
  - 150
  - 153
  has: if (msg.sender != intent.owner && msg.sender != intent.filler) revert InvalidFiller();
  says: the order's owner or its named filler can cancel it with a direct call
  for:
  - notes
- id: expiry
  source: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  file: project/contracts/market/TradeReactor.sol
  line: 146
  has: if (block.timestamp > intent.expiration) revert IntentExpired(intent.expiration);
  says: an order stops being accepted after its expiration
  for:
  - notes
- id: signer-code
  code: '0xc2bc464ce73e25a3d6e92651fa59336e1918f6d2'
  is: empty
  bytes: 0
  says: the seller's account held no code at the block
  for:
  - what
- id: delegated
  code: '0x51d2d4585c3bc0eeea3dd1e0f7547669af810844'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: an account that traded here holds an EIP-7702 delegation, not real code
  for:
  - what
- id: delegated-buyer
  code: '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: the buyer of the replayed trade also holds an EIP-7702 delegation
  for:
  - notes
- id: tx
  tx: '0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f'
  to: '0x1e31565d4faa26322067481f3bb69a341b45cf4d'
  ok: true
  says: a real transaction settled two signed orders at block 26,348,969
  for:
  - evidence-2
- id: fill-seller
  call: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: filledAmount(bytes32)(uint256)
  args:
  - '0xdaf2cfabe38ee372bad20230e0bcc6fc506dd169b0b0bc245e2dfac76d80d935'
  is: 1
  at: 26348969
  says: this contract filled the seller's order in that block
  for:
  - evidence-2
- id: fill-buyer
  call: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: filledAmount(bytes32)(uint256)
  args:
  - '0xb2f8afdf5ad19c17d2f54fe22fc1d8ddf33ba59f4c143643ef50a8c1fa7edd7f'
  is: 1
  at: 26348969
  says: this contract filled the buyer's order in the same trade
  for:
  - notes
- id: replay-today
  replay: '0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f'
  run: today
  ok: true
  says: the trade runs under the current rules
  for:
  - evidence-2
- id: replay-eip
  replay: '0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f'
  run: eip8151
  ok: true
  says: the same trade also runs with the change and nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f'
  run: eip8151_signer_code
  ok: false
  says: the trade fails when the seller's account holds real code
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f'
  run: eip8151_signer_delegated
  ok: true
  says: the trade still settles when that account holds an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change drops a recovery for real code and keeps one for an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-slot
  storage: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-owner
  selector: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x699b77b40bef9eba25c39b480c20c38cf7abad81'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: wrapper-sig
  call: '0x1e31565d4faa26322067481f3bb69a341b45cf4d'
  data: '0x42d4c34000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000003a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2bc464ce73e25a3d6e92651fa59336e1918f6d20000000000000000000000001e31565d4faa26322067481f3bb69a341b45cf4d0000000000000000000000002e880962a9609aa3eab4def919fe9e917e99073b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000b58e61c3098d85632df34eecfb899a1ed80921cb00000000000000000000000000000000000000000000002d89577d7d40200000000000000000000000000000000000000000000000000000000000006abac103000000000000000000000000000000000000000000000000000000006b3168030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e1ab20a933f21e839196d814d395d090a786446a753183f056d8954b252dcb42ddad8436df8ff00d941735c71526b08d8161f619329b5e3ea3f1e041130cdba1a000000000000000000000000000000000000000000000000000000000000000000000000000000000000004651e7d54bd93b6acee700d9ec1e7dc382cf07720000000000000000000000001e31565d4faa26322067481f3bb69a341b45cf4d000000000000000000000000b58e61c3098d85632df34eecfb899a1ed80921cb0000000000000000000000000000000000000000000000007492cb7eb14800000000000000000000000000002e880962a9609aa3eab4def919fe9e917e99073b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006aec861b000000000000000000000000000000000000000000000000000000006b632d1b000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a9e62339fce23e97158b6b1cd531e38596f0343fc58f0b5ee98398568d5c4ade64df3f834b3478a60015ce10ce3ea65d8f3ee195eb4e81eb63c19c9568079d211b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x59f0941e75f2f77ca4577e48c3c5333a3f8d277b'
  at: 26348968
  reverts_with: '0x8baa579f'
  says: the same call with one signature byte flipped reverts with this contract's InvalidSignature
  for:
  - notes
- id: wrapper-owner
  call: '0x1e31565d4faa26322067481f3bb69a341b45cf4d'
  data: '0x42d4c34000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000001e31565d4faa26322067481f3bb69a341b45cf4d0000000000000000000000002e880962a9609aa3eab4def919fe9e917e99073b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000b58e61c3098d85632df34eecfb899a1ed80921cb00000000000000000000000000000000000000000000002d89577d7d40200000000000000000000000000000000000000000000000000000000000006abac103000000000000000000000000000000000000000000000000000000006b3168030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e1ab20a933f21e839196d814d395d090a786446a753183f056d8954b252dcb42ddad8436df8ff00d941735c71526b08d8161f619329b5e3ea3f1e041130cdba1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000004651e7d54bd93b6acee700d9ec1e7dc382cf07720000000000000000000000001e31565d4faa26322067481f3bb69a341b45cf4d000000000000000000000000b58e61c3098d85632df34eecfb899a1ed80921cb0000000000000000000000000000000000000000000000007492cb7eb14800000000000000000000000000002e880962a9609aa3eab4def919fe9e917e99073b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006aec861b000000000000000000000000000000000000000000000000000000006b632d1b000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a9e62339fce23e97158b6b1cd531e38596f0343fc58f0b5ee98398568d5c4ade64df3f834b3478a60015ce10ce3ea65d8f3ee195eb4e81eb63c19c9568079d211b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x59f0941e75f2f77ca4577e48c3c5333a3f8d277b'
  at: 26348968
  reverts_with: '0x815e1d64'
  says: the same call with the order's owner changed reverts with this contract's InvalidSigner
  for:
  - notes
- id: delegated-2
  code: '0x0009c184bff0bcb676f9dde07b7d7c61bcee1687'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: the other signer of the later trade also holds an EIP-7702 delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-699b77b4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TradeReactor: a PQ-21 migration notice, kept. The contract accepts an order only from the owner''s
    own ECDSA signature (process at 0xd8921516), so an account that takes real code can no longer have an order
    accepted here; a delegation still works. The cited trade runs through the filler 0x1e31565d, which has no ecrecover
    and calls this contract''s process, and a flipped signature byte in the same call reverts with this contract''s
    InvalidSignature while a changed owner reverts InvalidSigner, so the failing check is this contract''s own.
    Three of the four signers in the two recorded trades hold EIP-7702 delegations and the seller is a plain account,
    which the card states. Upgradeable no rests on the zero EIP-1967 slots; a 0xf4 byte in the trailing metadata
    is why the tool leaves it empty. The contract holds no ETH or tokens and has no owner or upgrade. INFORMATIONAL,
    PQ-21. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: process recovers each order's signer with ecrecover and requires the owner, the cited trade runs through the filler which calls this contract's process (a flipped signature byte reverts InvalidSignature and a changed owner InvalidSigner), a real order verifies today and fails only with code at the signer, and the contract holds no ETH or tokens with zero EIP-1967 slots. An account that takes real code can no longer enter, which is the PQ-21 notice."
  claims: "b7718eaf513c91a36ba713d4416ac2051560aa1860a056fb5a960be9aa463643"
related: []
---

## What happens

TradeReactor matches signed buy and sell orders, accepting each only from the owner's own ECDSA signature. An account that takes real code can no longer have an order accepted here; an EIP-7702 delegation keeps working. Tokens move in the same call, so a refused order locks nothing.

## Evidence

- [The verifier](https://etherscan.io/address/0x699b77b40bef9eba25c39b480c20c38cf7abad81#code) recovers each order's signer with ecrecover and reverts unless it equals the order's owner.
- [This trade](https://etherscan.io/tx/0x17427561e83a58d30bb2865ec2038ed9e342f931a189670a667f4c179110365f) filled two orders; with real code at a signer it reverts, with a 7702 delegation it still settles.
- [process](https://etherscan.io/address/0x699b77b40bef9eba25c39b480c20c38cf7abad81#code) moves both owners' tokens in the same call, after both signatures are checked.

## Reviewer notes

### Mechanism

signalIntent and process call verify, which calls verifyIntentSignature: it rebuilds the EIP-712 digest from the order's fields, takes (v, r, s) from a 65-byte signature, calls ecrecover, and reverts with InvalidSignature when no address comes back and InvalidSigner when the address is not the order's owner. No function registers an order for its caller and neither ERC-1271 selector is in the code, so an account with real code has no way in. process checks both orders before it pulls either owner's tokens, so a refused order moves nothing. The two trades the study's window holds reached this contract through a filler contract that forwards the orders; in the replayed one, a bad signature reverts with this contract's InvalidSignature and a changed owner with InvalidSigner, so the check that fails is this contract's. The EIP-1967 slots are empty and the code has no owner or upgrade function; the 0xf4 byte that makes the tool leave upgradeability empty sits in the trailing metadata.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an account with code: neither isValidSignature selector is in the runtime code, and a signature by another key reverts with InvalidSigner.
- Ruled out: A direct call that places an order: signalIntent and process both verify the owner's signature, and cancelIntent only cancels, for the order's owner or its named filler.
- Ruled out: A signature another party relied on and this contract checks later: each signature is checked in the call that moves the tokens, and the order's owner can cancel it directly or let it expire, so migrating takes nothing from anyone.
- Ruled out: Something that fails on activation day: the same transaction also succeeds under EIP-8151 alone, and the recovery is a plain ecrecover call with no gas option, so no fixed or tight gas amount breaks it.
- Ruled out: An unused implementation or a proxy: this address runs its own code, both EIP-1967 slots are empty, and real trades filled orders in its own storage.
- Ruled out: An EIP-7702 delegation being lost: the buyer of the replayed trade holds one, the two signers of the later trade hold one, and the delegated replay run succeeds, so a delegation keeps trading.
- Ruled out: A copy of another address's row: the dossier lists no other address running this code, and the header facts are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
