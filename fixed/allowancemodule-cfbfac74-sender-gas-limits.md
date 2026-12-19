---
id: allowancemodule-cfbfac74-sender-gas-limits
format: 2
title: AllowanceModule transfers relayed with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The relayer sets each transfer's gas limit; two real transfers with under 1,000 gas to spare fail
  under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  name: AllowanceModule
  code: verified
  code_url: https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9998
  whose: users
  basis: held
activity:
  txs_90d: 2179
impact: liveness
action: Have relayers that send executeAllowanceTransfer re-estimate gas after EIP-8151 activates, or pad their
  tight limits.
evidence_level: executed
checks:
- id: recover
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 270
  has: owner = ecrecover(keccak256(transferHashData), v, r, s);
  says: a plain ECDSA signature of the delegate is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: recover-ethsign
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 267
  has: owner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(transferHashData))),
    v - 4, r, s);
  says: an eth_sign signature (v above 30) is recovered with ecrecover too
  for:
  - evidence-1
  - what
- id: match
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 244
  has: expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer
  says: the recovered address must be the named delegate and listed for the Safe
  for:
  - evidence-1
  - what
- id: pay
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 282
  has: require(safe.execTransactionFromModule(token, 0, data, Enum.Operation.Call), "Could not execute token transfer");
  says: the module pays the tokens out of the Safe and reverts if that call fails
  for:
  - what
- id: rec-gas
  bytecode: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL given GAS: the code fixes no gas amount'
  for:
  - action
  - justification
  - what
- id: tx1
  tx: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  to: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  ok: true
  says: a relayed transfer, limit 101,737, gasUsed 100,754, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0xac663e0314cfc530384e7dade04d7ddc8b98e49ae8cf577d8d9244198bc0409b'
  to: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  ok: true
  says: a relayed transfer, limit 84,415, gasUsed 83,501, succeeded
  for:
  - justification
  - what
- id: relayer-code
  code: '0xbfb9a34f9ff3074989299c831fdf454210b42479'
  is: empty
  says: 'the relayer that sent both has no code: it sets its own gas limits'
  for:
  - action
  - justification
- id: relayer-nonce
  nonce: '0xbfb9a34f9ff3074989299c831fdf454210b42479'
  is: 1788
  says: the relayer has nonce 1,788 at the block
  for:
  - notes
- id: r1-today
  replay: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  run: today
  ok: true
  says: the first transfer succeeds replayed as sent, 100,754 gas
  for:
  - evidence-2
  - what
- id: r1-8151
  replay: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  run: eip8151
  ok: false
  says: under EIP-8151 the first transfer reverts at its limit of 101,737
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r1-deleg
  replay: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  run: eip8151_signer_delegated
  ok: false
  says: 'it reverts the same with the signer delegated, which still recovers: gas'
  for:
  - evidence-2
- id: r2-today
  replay: '0xac663e0314cfc530384e7dade04d7ddc8b98e49ae8cf577d8d9244198bc0409b'
  run: today
  ok: true
  says: the second transfer succeeds replayed as sent, 83,501 gas
  for:
  - what
- id: r2-8151
  replay: '0xac663e0314cfc530384e7dade04d7ddc8b98e49ae8cf577d8d9244198bc0409b'
  run: eip8151
  ok: false
  says: under EIP-8151 the second transfer reverts at its limit of 84,415
  for:
  - justification
  - what
- id: enabled
  call: '0xdcdaa31a3645cc086c066416ea240d366a1d67d4'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  is: true
  says: the Safe that paid in both transfers has this module enabled
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  is: '10001000100'
  says: the module itself holds 10,001.0001 USDC
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
- id: usdc-before
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  is: '0'
  at: 16289888
  says: the module held no USDC before block 16,289,889
  for:
  - whose
- id: usdc-after
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  is: '10000000000'
  at: 16289889
  says: 10,000 USDC arrived in block 16,289,889
  for:
  - whose
- id: mistake-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000163407fda1a93941358c1bfda39a868599553b6d'
  - '0x000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  from: 16289889
  to: 16289889
  count: 1
  has: 02540be400
  says: the 10,000 USDC came from Safe 0x1634...3b6d
  for:
  - whose
- id: mistake-tx
  tx: '0x12ca943a7b5773383658920b3c37d03eeb45701cd573dbb81b2607073213bd00'
  to: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  ok: true
  says: it was that Safe's allowance transfer through this module, naming the module as recipient
  for:
  - whose
- id: one-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000e4177a1365ac785831dc6a862f69c1fda107a7e9'
  - '0x000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  from: 16775624
  to: 16775624
  count: 1
  has: 0f4240
  says: 1 USDC came from Safe 0xe417...a7e9
  for:
  - whose
- id: one-tx
  tx: '0xec5f9c28205d143a274671dfa8454e983a4e0473826a9d4ae61f07bd3b8f8c10'
  to: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  ok: true
  says: also an allowance transfer through this module naming the module as recipient
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cfbfac74-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: established, not ''not established''. The module''s 10,001.0001 USDC is 10,000 USDC from
    Safe 0x163407fd...3b6d''s allowance transfer naming the module as recipient (tx 0x12ca943a..., block 16,289,889)
    and 1 USDC from Safe 0xe4177a13...a7e9 the same way (tx 0xec5f9c28..., block 16,775,624), plus 0.0001 dust;
    no function moves the module''s own tokens, so it has been stuck since 2022 and EIP-8151 changes nothing for
    it. Set whose to users (those Safes''), and say the money EIP-8151 delays is the (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Safe AllowanceModule: relayed transfers recover the cold delegate''s signature with no fixed gas;
    transfers 0x97afbffd (~980 spare) and 0xac663e03 (~910 spare), sent to the module by EOA relayer 0xbfb9...2479,
    revert in EIP-8151 replays (the Safe''s token call runs out of gas). The relayer sets limits. LOW PQ-18, liveness,
    users (the module''s stuck 10,001 USDC came from Safes'' own transfers), candidate (no more-gas run). Refuter
    objected only to whose; the reader set it with the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

AllowanceModule pays out a Safe's tokens on a delegate's ECDSA signature, recovered with ecrecover; the code fixes no gas amount for the recovery. Under EIP-8151 two real transfers sent by a relayer with under 1,000 gas to spare fail; both succeed today.

## Evidence

- [executeAllowanceTransfer](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) recovers the delegate's signature with ecrecover and requires a delegate of the Safe.
- [A relayed transfer](https://etherscan.io/tx/0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd) succeeds replayed today and reverts under EIP-8151 at its limit of 101,737, also with the signer delegated.

## Reviewer notes

### Mechanism

executeAllowanceTransfer (AlowanceModule.sol, lines 150-196) updates the allowance; checkSignature (241-247) recovers the signer (250-274: empty signature or v 1 means msg.sender; v above 30 is eth_sign, line 267; else line 270), requires the named delegate listed for the Safe (244), then calls the Safe's execTransactionFromModule (282). Each recovery is a STATICCALL to address 1 given GAS: no fixed gas amount. The delegate's address is only calldata and a storage key before the recovery, so it is cold: EIP-8151 adds 3,100. Txs 0x97afbffd (block 26,348,149) and 0xac663e03 (block 26,355,456): 0xbfb9a34f9ff3074989299c831fdf454210b42479 (no code) relays 50 USDC from Safe 0xdcdaa31a3645cc086c066416ea240d366a1d67d4 on delegate 0x73d445bffce4dffd0580677736163bf5ff831eb3's eth_sign signature, payment 0. Limits 101,737 and 84,415; gasUsed 100,754 and 83,501. Author's eth_call bisect from the relayer at the block before each: smallest passing 100,754 and 83,501, so 983 and 914 spare. Not re-runnable. The eip8151 replays revert (the Safe's inner transfer runs short, line 282 reverts); with the signer delegated, which still recovers, the same.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: both recoveries are a STATICCALL to address 1 given all but 1/64 of the remaining gas (bytes 6020604051602081039080840390855afa, twice).
- Ruled out: a bundled signature in 0x97afbffd or 0xac663e03: each is the relayer's direct call of executeAllowanceTransfer; the only signature checked is the delegate's, and the Safe's module call checks no owner signature.
- Ruled out: a claim about every transfer: only these two relayed transfers' margins are measured; limits padded by more than the extra recovery cost, and estimates made after activation, pass.
- Ruled out: the delegates' signed shortcut (a delegate whose account takes real code can still call executeAllowanceTransfer itself with an empty signature) is the separate signed-shortcut-lost row on this address, not folded here.
- Ruled out: the module's own 10,001.0001 USDC: no function of the module moves tokens it holds itself (transfer only calls the Safe), and EIP-8151 does not change that.
- Ruled out: the filed format-1 card says the transactions pass with more gas: no more-gas run is in this dossier, so this card stays a candidate.

### Questions

- Replay 0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this transfer needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
