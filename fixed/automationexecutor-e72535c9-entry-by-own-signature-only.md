---
id: automationexecutor-e72535c9-entry-by-own-signature-only
format: 2
title: Automation users can no longer trade once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  name: AutomationExecutor
  code: verified
  code_url: https://etherscan.io/address/0xe72535c932fa86d4df17c8c30804195a932a9512#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Offer users an executor that asks owners with real code through ERC-1271 before they move their accounts
  to real code.
evidence_level: source
checks:
- id: relayer
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 297
  has: if (!authorizedRelayers[msg.sender]) revert NotAuthorizedRelayer();
  says: execute reverts unless an authorized relayer sends it
  for:
  - evidence-1
  - what
  - justification

- id: verify
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 305
  has: _verifyPermission(perm, params.signature);
  says: execute checks the signed policy before any trade
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 724
  has: address signer = ECDSA.recover(digest, signature);
  says: the policy's signer is recovered with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 726
  has: if (signer != perm.owner) revert InvalidSignature();
  says: the recovered address must be the policy's owner, the user named in the call
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - action
  - evidence-2
  - what
- id: setrelayer
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 440
  has: function setRelayer(address relayer, bool authorized) external onlyOwner {
  says: only the contract owner adds or removes relayers
  for:
  - what
- id: owner
  call: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: owner()(address)
  is: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  says: the contract owner at the block
  for:
  - notes
  - justification

- id: ownereoa
  code: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernotrelayer
  call: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  is: false
  says: the owner is not itself an authorized relayer at the block
  for:
  - notes
- id: paused
  call: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: globalPaused()(bool)
  is: false
  says: the executor is not paused at the block
  for:
  - notes
- id: pull
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 548
  has: IERC20(address(weth)).safeTransferFrom(perm.owner, address(this), totalCost);
  says: a buy pulls the user's WETH during the trade
  for:
  - justification
- id: paytok
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 617
  has: IERC20(tokenAddr).safeTransfer(perm.owner, tokensReceived);
  says: a buy sends the tokens bought to the user in the same call
  for:
  - justification
- id: payeth
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 700
  has: '(bool ok3, ) = payable(perm.owner).call{value: ethReceived}("");'
  says: a sell pays the user's ETH with a full-gas call in the same call
  for:
  - justification
- id: revoke
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 384
  has: policyNonce[msg.sender][policyId] = newNonce;
  says: a user revokes a policy by a direct call
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe72535c932fa86d4df17c8c30804195a932a9512'
  is: 6250000000000
  says: the executor holds 6,250,000,000,000 wei at the block
  for:
  - notes
- id: withdraw
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 506
  has: function withdrawETH(address to, uint256 amount) external onlyOwner {
  says: the owner can withdraw ETH the executor holds
  for:
  - notes
- id: fee-recipient
  call: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: platformFeeRecipient()(address)
  is: '0x3fc9ab11ed43ce6142fbe5519301a1953c040306'
  says: platformFeeRecipient is the owner 0x3fc9...
  for:
  - what
  - justification

- id: fee-bps
  call: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  fn: platformFeeBps()(uint16)
  is: 225
  says: the platform fee is 2.25% at the block
  for:
  - what
  - justification

- id: fee-line
  source: '0xe72535c932fa86d4df17c8c30804195a932a9512'
  file: contracts/automation/AutomationExecutor.sol
  line: 572
  has: 'payable(platformFeeRecipient).call{value: platformFeeAmount}'
  says: a trade pays the platform fee to platformFeeRecipient, the owner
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
- who: r-e72535c9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AutomationExecutor: a trade counts only when the policy''s ECDSA signature recovers its user (line
    726; no ERC-1271), and only relayers the contract owner authorizes send execute (lines 297, 440); the owner,
    an EOA, is not a relayer. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209). Correction by the reader on the refuter''s wording note: what-1 now says the contract
    owner authorizes relayers, not ''the owner'', which readers could take for the user. Refuter agrees otherwise.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. AutomationExecutor: a trade counts only when the policy's ECDSA signature recovers its user (line 726; no ERC-1271), and only relayers the contract owner authorizes send execute (lines 297, 440); the owner, an EOA, is not a relayer. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Correction by the reader on the refuter's wording note: what-1 now says the contract owner authorizes relayers, not 'the owner', which readers could take for the user. Refuter agrees otherwise."
  claims: "ee776dc9499494aca19e5c894f010a8dfa585ce07e6179909a204a42fc9794cc"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "883843ed82e7026824dcbd00fbeaadf89b5a0c20f769b58136d0887a3a13197b"

related: []
---

## What happens

Users sign a trading policy once; relayers the owner authorizes trade under it. A policy counts only if ECDSA recovers the user. The relayer's side earns the platform fee, so it can call the user's wallet first. An EIP-7702 delegation still recovers.

## Evidence

- [execute](https://etherscan.io/address/0xe72535c932fa86d4df17c8c30804195a932a9512#code) reverts unless an authorized relayer sends it, then checks the policy's signature.
- [_verifyPermission](https://etherscan.io/address/0xe72535c932fa86d4df17c8c30804195a932a9512#code) recovers the signer with ECDSA and reverts unless it is the policy's owner; no ERC-1271 path exists.

## Reviewer notes

### Mechanism

execute (lines 288-375) reverts when globalPaused is set (false at the block) or when msg.sender is not in authorizedRelayers (line 297), then calls _verifyPermission (line 305). _verifyPermission (lines 707-727) hashes the EIP-712 PolicyPermission, recovers the signer with OpenZeppelin ECDSA.recover (line 724) and reverts with InvalidSignature unless it equals perm.owner (line 726). Only then does a buy pull the owner's WETH (line 548) and send the tokens bought to the owner (line 617), or a sell pull the owner's tokens and send the ETH to the owner with a full-gas call (line 700). Under EIP-8151 alone a policy owner whose account has real code recovers nothing, so every trade of its policies reverts. The relayer sends the call and its side earns the platform fee (the platform fee goes to platformFeeRecipient, the owner (checks fee-recipient, fee-bps, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: no function places a trade for a user without the signed policy; revokePolicyPermission and setPolicyPaused work on msg.sender (lines 381-386, 404-407), so a user with real code can still revoke or pause by a direct call.
- Ruled out: ERC-1271: the runtime code has no isValidSignature selector 0x1626ba7e, and _verifyPermission compares the ECDSA result only.
- Ruled out: a signature rechecked later: the signature is checked in the same call that uses it, and the relayer has delivered nothing before that check.
- Ruled out: locked funds: the executor pulls the user's WETH or tokens and pays the result back in the same call; the ETH payout to the user is a full-gas call (line 700), not a 2,300-gas transfer. It holds 6,250,000,000,000 wei at the block, which the owner can withdraw with withdrawETH (lines 506-510).
- Ruled out: a fixed gas amount: the recovery runs through ECDSA.recover with all remaining gas.
- Ruled out: the contract owner is not an authorized relayer at the block (authorizedRelayers(owner) is false); which addresses are relayers is only in RelayerUpdated logs, which were not read.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
