---
id: redstonepulloracle-470139ef-sender-gas-limits
format: 2
title: RedStone price updates fail on their sender's gas limit under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the code fixes no gas amount for the recovery, so a new estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  name: RedStonePullOracle
  project: tokemak
  label: 'deployed by Tokemak: Deployer 1'
  code: verified
  code_url: https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code
  copies: 2
  family: 703ac7e99a527772afedb0a03557ba82
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Have the accounts that send these price updates re-estimate their gas limits after EIP-8151 activates.
evidence_level: executed
checks:
- id: entry
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  lines:
  - 81
  - 90
  has: getOracleNumericValuesAndTimestampFromTxMsg(feedIds);
  says: the update verifies the RedStone payload before it sets any price
  for:
  - what
- id: perpackage
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: lib/redstone-evm-connector/packages/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 232
  - 237
  has: SignatureLib.recoverSignerAddress(
  says: each data package's signer is recovered and looked up on the update path
  for:
  - evidence-1
  - what
- id: rec
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: lib/redstone-evm-connector/packages/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer comes from a plain ecrecover, which costs more under EIP-8151
  for:
  - evidence-1
  - what
- id: idx
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  lines:
  - 189
  - 197
  has: revert SignerNotAuthorised(signerAddress);
  says: a recovered address outside the stored list is rejected
  for:
  - evidence-1
  - what
- id: thr
  call: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: '3'
  says: three distinct stored signers are required
  for:
  - what
- id: signers
  call: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  fn: authorizedSigners()(address[])
  args: []
  is:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  - '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  - '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  - '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  says: five signers are stored
  for:
  - evidence-1
  - what
- id: setprices
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  line: 131
  has: customOracle.setPrices(baseTokens, values, queriedTimestamps, denominations);
  says: the verified prices go to Tokemak's custom oracle
  for:
  - what
- id: gasall
  bytecode: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the ecrecover call takes GAS: the code fixes no amount for it'
  for:
  - evidence-3
  - justification
  - what
- id: tx
  tx: '0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7'
  to: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  ok: true
  says: 'a real update to this contract: 92,211 gas limit, 91,266 used, block 26,403,480'
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7'
  run: today
  ok: true
  says: replayed under today's rules the update passes as sent
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it fails with the gas its sender gave
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7'
  run: eip8151_signer_delegated
  ok: false
  says: 'with a 7702 delegation at the signer it fails the same way: the gas, not the code'
  for:
  - notes
- id: sender
  code: '0x1b9841a65c6777fde03be97c9a9e70c3d5c01e9c'
  is: empty
  says: 'the account that sends the update has no code: it sets its own limit'
  for:
  - action
  - what
- id: sender-nonce
  nonce: '0x1b9841a65c6777fde03be97c9a9e70c3d5c01e9c'
  is: 114034
  says: 'the sender is live at the block: 114,034 transactions sent'
  for:
  - what
- id: role
  call: '0x37767cbff88cb623e9404e959560984f7d742df6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x83decae20f8c60e8face90e2f68d7eb8522e50f266968cec423d6dae0346f478'
  - '0x1b9841a65c6777fde03be97c9a9e70c3d5c01e9c'
  is: true
  says: the sender holds the update's executor role at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs up to 3,100 more when the recovered account is cold
  for:
  - justification
- id: team
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  line: 2
  has: Tokemak Foundation
  says: the verified file's copyright line names Tokemak Foundation
  for:
  - project
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: a stored signer has no real code at the block
  for:
  - what
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: a stored signer has no real code at the block
  for:
  - what
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: a stored signer has no real code at the block
  for:
  - what
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: a stored signer has no real code at the block
  for:
  - what
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: a stored signer has no real code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-470139ef, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: RedStonePullOracle checks 3 of 5 RedStone signers with ecrecover and fixes no gas amount (the compiled
    call passes GAS), so a real price update that used 91,266 of its 92,211 gas limit fails only on its sender''s
    limit under EIP-8151: kept as LOW, PQ-18 (breaks at activation), with the fix to re-estimate the gas limit.
    The replay is a direct call to this contract''s own updatePriceWithFeedId and the only earlier call (accessController.hasRole)
    checks no signature. The dossier has no eip8151_more_gas run, so the card stays a candidate with that question
    open, as AUTHOR.md asks. Refuter agreed; no corrections. Checked with verify_card.py (accept). project tokemak
    rests on the source''s copyright line.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updatePriceWithFeedId recovers each package with ecrecover given GAS (no fixed amount), 3 of 5 stored signers; the real tx 0xf5f7b461 used 91,266 of 92,211 and fails in the dossier's eip8151 run only"
  claims: "8649a477ddcebdc349d5b81759265ea0a3e173a67b89c3105eeb3935fc03347b"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: the real update had 945 gas of headroom, three recoveries cost up to 3,100 more each when cold, and the code passes GAS to the recovery, so the sender's limit is what fails."
  claims: "8649a477ddcebdc349d5b81759265ea0a3e173a67b89c3105eeb3935fc03347b"
related: []
---

## What happens

RedStonePullOracle sets Tokemak's custom oracle prices from RedStone packages, recovering each signer with ecrecover; 3 of 5 stored signers must sign. It fixes no gas for the recovery. The path is open at the block; a real update used 91,266 of its 92,211 gas limit and fails under EIP-8151.

## Evidence

- [updatePriceWithFeedId](https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code) recovers each package's signer with ecrecover and keeps only the 5 stored signers.
- [A real update](https://etherscan.io/tx/0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7) to this contract used 91,266 of its 92,211 gas and fails replayed under EIP-8151.
- [The compiled call](https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code) passes GAS to the recovery, so the code fixes no amount and the sender's limit is what fails.

## Reviewer notes

### Mechanism

updatePriceWithFeedId (selector 0xe3fcdad6, RedStonePullOracle.sol 81-132) runs for holders of CUSTOM_ORACLE_EXECUTOR on access controller 0x37767cbff88cb623e9404e959560984f7d742df6 and calls getOracleNumericValuesAndTimestampFromTxMsg (line 90). For each data package, RedstoneConsumerBase._extractDataPackage recovers the signer in SignatureLib.recoverSignerAddress (line 25, a plain ecrecover) and requires it in signerAddressToIndex (RedStonePullOracle 189-197), with 3 distinct of 5 stored signers; the prices go to customOracle.setPrices (line 131). The compiled recovery is a STATICCALL to address 1 given GAS (60019060a0...5afa): no amount is fixed, so only the sender's limit bounds it. 0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7 (block 26,403,480) calls this address directly with selector 0xe3fcdad6, one feedId and its signed packages: 91,266 gas used of a 92,211 limit (receipt). The replay passes today, fails under EIP-8151 (92,101 gas of the limit), fails the same way with a 7702 delegation at the signer, and fails earlier (48,117) with real code there. Sender 0x1b9841a65c6777fde03be97c9a9e70c3d5c01e9c has no code, nonce 114,034 and the executor role at the block; all five signers have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL given GAS, so the fault is the sender's limit (gasall).
- Ruled out: another signed step in the same transaction: it calls this address directly, and before the recovery the only call is accessController.hasRole, which checks no signature.
- Ruled out: the signer-code rule as the cause: a 7702 delegation at the signer keeps recovering and the run still fails, while real code there fails earlier at 48,117 gas.
- Ruled out: a dormant or closed path: the sender holds the executor role at the block and the replayed update is 35,519 blocks before it.
- Ruled out: the signer's real-code path: the address's own rotate-signer-before-migrating card covers it; this card claims only the gas failure.
- Ruled out: the old card's claim that more gas fixes it: no more-gas run is in the dossier, so the card does not say it.

### Questions

- Replay 0xf5f7b4618e60c37842a09c2885a290f70eff32c1c559037d4cddeef6d1ff59c7 with run eip8151_more_gas: the dossier has no more-gas run, so the gas an update needs under EIP-8151 is not measured; a higher limit's effect rests on the code passing GAS to the recovery.
- Which accounts send the other updates: only one call in the 90 days to the block was replayed, so whether other senders' limits are as tight is unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
