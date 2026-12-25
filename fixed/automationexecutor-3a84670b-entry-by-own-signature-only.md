---
id: automationexecutor-3a84670b-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer run signed trade policies
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the relayer sends and its operator is paid 2.25%, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  name: AutomationExecutor
  code: verified
  code_url: https://etherscan.io/address/0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a version that asks policy owners with real code through ERC-1271, as this contract cannot be upgraded.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 865
  has: address signer = ECDSA.recover(digest, signature);
  says: the policy signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 867
  has: if (signer != perm.owner) revert InvalidSignature();
  says: the recovered address must equal the policy owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 340
  has: _verifyPermission(perm, params.signature);
  says: every trade checks the policy signature
  for:
  - what
- id: relayer
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 332
  has: if (!authorizedRelayers[msg.sender]) revert NotAuthorizedRelayer();
  says: only an authorized relayer can send a trade
  for:
  - evidence-2
  - what
- id: pull-weth
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 689
  has: IERC20(address(weth)).safeTransferFrom(perm.owner, address(this), totalCost);
  says: a buy pulls WETH from the policy owner by allowance
  for:
  - justification
  - what
- id: pull-tok
  source: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  file: contracts/automation/AutomationExecutor.sol
  line: 791
  has: IERC20(tokenAddr).safeTransferFrom(perm.owner, address(this), tokensToSell);
  says: a sell pulls tokens from the policy owner by allowance
  for:
  - justification
  - what
- id: notpaused
  call: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  fn: globalPaused()(bool)
  is: false
  says: trading is not paused at the block
  for:
  - evidence-2
- id: owner-relayer
  call: '0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  is: false
  says: the owner is no longer an authorized relayer
  for:
  - notes
- id: owner-eoa
  code: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: owner-nonce
  nonce: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  is: 27
  says: the owner has sent 27 transactions
  for:
  - notes
- id: "pays"
  source: "0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4"
  file: "contracts/automation/AutomationExecutor.sol"
  line: 713
  has: "(bool success, ) = payable(platformFeeRecipient).call{value: platformFeeAmount}(\"\");"
  says: "each trade pays the platform fee"
  for:
  - what
  - justification
- id: "rate"
  call: "0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4"
  fn: "platformFeeBps()(uint16)"
  is: 225
  says: "the platform fee is 2.25% at the block"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4"
  fn: "platformFeeRecipient()(address)"
  is: "0x3fc9ab11ed43ce6142fbe5519301a1953c040306"
  says: "the fee goes to the account that owns the contract"
  for:
  - what
  - justification
- id: "owner-same"
  call: "0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4"
  fn: "owner()(address)"
  is: "0x3fc9ab11ed43ce6142fbe5519301a1953c040306"
  says: "the owner, who lists the relayers, is the same account"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a84670b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AutomationExecutor: execute is sent by authorized relayers only (line 332) and needs the policy owner''s
    EIP-712 ECDSA signature; no ERC-1271, no upgrade. Stays a candidate with its questions on the relayers and on
    use. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21
    15:00 on #4194: the signer loses, and another party sends the checking call, which the card''s check names;
    until the owner rules, such rows do not move to fixed/. Corrected by the reader after the refuter: unfixed added
    and What happens rewritten to say who sends.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: policy check requires ECDSA.recover == perm.owner (865-867), relayer-only execute (332), no 1271 or upgrade; checks ok; candidate with its q; sender gate checked: PQ-21, unfixed no-vouch per lead ruli"
  claims: "45167f6a33c7a29cb6ecb34bc4af461576c9cbf02bf2c3a956cff6f05054a049"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and its operator is paid 2.25%, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and its operator is paid 2.25%, so by the sender ruling it can call the user's wallet first: covered."
  claims: "443d189ed85c9c31a515de52e62801ce2148819a1cff13023b1436c743e480d3"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayer, pays and fee-to show an authorized relayer sends and the platform's fee account is paid 2.25% on the call, so the sender's side earns: covered"
  claims: "443d189ed85c9c31a515de52e62801ce2148819a1cff13023b1436c743e480d3"
related: []
---

## What happens

Relayers run a user's signed trade policy, pulling the user's WETH or tokens; ECDSA must recover its owner. The relayer sends the call and its operator is paid 2.25%, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- The [policy check](https://etherscan.io/address/0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4#code) recovers the signature with ECDSA and reverts unless it equals the policy owner.
- The [trade function](https://etherscan.io/address/0x3a84670b40f5ff3e4fd5c1015f05bf0fcd7f5eb4#code) reverts for any caller that is not an authorized relayer; it is not paused at the block.

## Reviewer notes

### Mechanism

execute (lines 323-426) first requires globalPaused to be false and msg.sender to be an authorized relayer (line 332), then calls _verifyPermission (line 340). _verifyPermission (lines 848-868) builds the EIP-712 digest of the PolicyPermission and recovers it with OpenZeppelin ECDSA.recover, which calls the precompile with all gas, and reverts with InvalidSignature unless the recovered address equals perm.owner, an address in the call data. A buy then pulls WETH from perm.owner by allowance (line 689) and sends the bought tokens back to it (line 758); a sell pulls the owner's tokens (line 791) and sends the ETH back (line 841). Users act directly only to pause a policy or raise its nonce (lines 432-458); no function lets a user run a trade itself. The owner, a plain account with 27 transactions, sets relayers with setRelayer and is not itself a relayer at the block. The relayer sends the call and its operator is paid 2.25%, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _verifyPermission has none (lines 848-868).
- Ruled out: a direct path: execute is open only to authorized relayers (line 332); users can only pause a policy or bump its nonce.
- Ruled out: locked funds: the user's assets stay in the user's wallet and are pulled by allowance only during a trade (lines 689, 791), so a migrated user loses the service, not funds.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no fixed gas amount is on the path.

### Questions

- Which addresses are authorized relayers at block 26,438,999, and are they plain accounts or contracts that could call a user's wallet before execute? Only the RelayerUpdated logs of this contract show it; the owner is no longer one.
- Is execute still in use? The dossier lists no transactions to this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
