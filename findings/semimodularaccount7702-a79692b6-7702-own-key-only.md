---
id: semimodularaccount7702-a79692b6-7702-own-key-only
format: 2
title: SemiModularAccount7702 account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or store another
  signer first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  name: SemiModularAccount7702
  code: verified
  code_url: https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000#code
  copies: 30421
  family: '0x118eed5955df567ecb130242f2738085e769a59dfd92995c2b97d756f763f892'
value:
  usd: 90710
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Keep the EIP-7702 delegation, or store another signer with updateFallbackSignerData, before taking this
  logic as real code.
evidence_level: source
checks:
- id: deleg
  code: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  is: delegation
  target: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  says: the account's code is an EIP-7702 delegation to the verified SemiModularAccount7702 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: before
  code: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  is: empty
  at: 25984981
  says: the account had no code before block 25,984,982
  for:
  - notes
- id: nonce
  nonce: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  is: 3
  says: the account has nonce 3
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  is: '50267305559368068124'
  says: the account holds 50.27 ETH
  for:
  - evidence-3
  - what
  - whose
- id: name
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccount7702.sol
  line: 35
  has: contract SemiModularAccount7702 is SemiModularAccountBase {
  says: the logic is SemiModularAccount7702
  for:
  - name
  - what
- id: signer
  call: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  fn: getFallbackSignerData()(address,bool)
  is:
  - '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  - false
  says: the signer the account checks is the account itself, and fallback signing is enabled
  for:
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  slot: '0x5b9dc9aa943f8fa2653ceceda5e3798f0686455280432166ba472eca0bc17a32'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no fallback signer is stored and fallback signing is not disabled
  for:
  - evidence-2
  - what
- id: self
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccount7702.sol
  lines:
  - 84
  - 89
  has: return address(this);
  says: with no signer stored, the fallback signer is the address the code runs at
  for:
  - evidence-1
  - what
- id: uop
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccountBase.sol
  line: 128
  has: if (_checkSignature(fallbackSigner, userOpHash.toEthSignedMessageHash(), signatureSegment)) {
  says: a fallback user operation is checked against the fallback signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccountBase.sol
  lines:
  - 183
  - 184
  has: if (err == ECDSA.RecoverError.NoError && recovered == owner) {
  says: an EOA-type signature is recovered with ECDSA and accepted only if it equals the fallback signer
  for:
  - evidence-1
  - what
- id: noself1271
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccountBase.sol
  lines:
  - 190
  - 191
  has: if (owner == address(this)) {
  says: a contract-owner signature is refused when the signer is the account itself
  for:
  - evidence-1
  - what
- id: raw1271
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccount7702.sol
  line: 106
  has: return err == ECDSA.RecoverError.NoError && recovered == address(this);
  says: a bare ERC-1271 signature counts only if ECDSA recovers the account itself
  for:
  - evidence-1
  - what
- id: rt
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccountBase.sol
  line: 145
  has: if (msg.sender != fallbackSigner) {
  says: the runtime fallback route needs the call to come from the signer, here the account itself
  for:
  - what
- id: guard
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/ModularAccountBase.sol
  line: 682
  has: msg.sender != address(_ENTRY_POINT) && msg.sender != address(this)
  says: native functions skip the caller check only for the EntryPoint or the account itself
  for:
  - action
- id: plainexec
  call: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xcf7b49f6b61d27f600000000000000000000000000000000000000000000000000000000'
  says: a plain address cannot call execute on the account (ValidationFunctionMissing)
  for:
  - what
- id: noupgrade
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccount7702.sol
  lines:
  - 52
  - 53
  has: revert UpgradeNotAllowed();
  says: the logic cannot be upgraded in place
  for:
  - what
- id: setter
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/SemiModularAccountBase.sol
  lines:
  - 76
  - 79
  has: _storage.fallbackSigner = fallbackSigner;
  says: updateFallbackSignerData stores a new fallback signer
  for:
  - action
  - justification
- id: wrap
  source: '0x77021100bd87b7008e5e1989d0eb38555d0d0000'
  file: src/account/ModularAccountBase.sol
  lines:
  - 127
  - 128
  has: DensePostHookData postHookData = _checkPermittedCallerAndAssociatedHooks();
  says: updateFallbackSignerData's modifier checks who calls it
  for:
  - action
  - justification
- id: r-set
  call: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  data: '0x30009d5200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  is: 0x
  says: updateFallbackSignerData succeeds when the account calls it on itself
  for:
  - action
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: modwin
  logs: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  topic: '0xc36a28045e90a1163d24d4216c8cfd8c44c4e835a486fb84d511d6b9e0736db9'
  from: 25984982
  to: 25986981
  count: 0
  says: no validation module was installed in the delegation's first 2,000 blocks
  for:
  - notes
- id: modwin2
  logs: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  topic: '0xc36a28045e90a1163d24d4216c8cfd8c44c4e835a486fb84d511d6b9e0736db9'
  from: 25990000
  to: 25991999
  count: 0
  says: no validation module was installed in the blocks of the account's last transactions
  for:
  - notes
- id: vinst
  logs: '0xa79692b65bad10d7d2fe9de309a646fbe311d6a2'
  topic: '0xc36a28045e90a1163d24d4216c8cfd8c44c4e835a486fb84d511d6b9e0736db9'
  from: 25984982
  to: 26438999
  count: 0
  says: no ValidationInstalled from this account since it delegated (block 25,984,982)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a79692b6-own, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the account has not sent three transactions with its key. Its nonce of 3 is one EIP-7702
    authorization, included in a bundler''s handleOps transaction to the EntryPoint at block 25,984,982 (nonce 0
    -> 1, code empty -> delegation), plus two transactions it sent: a USDT transfer at 25,984,989 and an ETH transfer
    at 25,991,333. The card should say: ''holds 50.27 ETH of its own; its key signed its delegation and a user operation
    and sent two transactions.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 3, 50.27 ETH) delegated to Alchemy''s SemiModularAccount7702 0x7702...0000
    since block 25,984,982 (code empty before). The fallback signer slot is zero, so the signer is the account itself;
    user operations and the bare ERC-1271 mode need ECDSA to recover the account, the signer-contract ERC-1271 route
    refuses the account itself, and execute/runtime routes need the account as caller. Re-rated LOW -> INFORMATIONAL
    PQ-20 notice, impact funds-locked. Fix: keep the delegation or store another signer with updateFallbackSignerData
    first (succeeds from the account). Reader corrections: (1) answered the author''s module question by scanning
    every log the account emitted from its delegation block to 26,438,999 (2,000-block windows): none, so no module
    was installed; cited a ValidationInstalled count-0 check and removed the question (card confirmed); (2) the
    refuter''s one objection, ''has sent three transactions with its key'' (its nonce includes the EIP-7702 authorisation,
    carried in a bundler''s transaction): now ''has nonce 3'', in the sentence and the nonce check; resubmitted
    ACCEPTED. The pre-review card contract-0cfabe8a treats the no-signer-stored state as PQ-17; this card follows
    the PQ-20 ruling.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (30,422 to 30,421) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "eefe84658df43fcb5498f9e9fcf9d606bd493acf9fdecb9ce5c3a68186f18f6c"
related: []
---

## What happens

This account runs SemiModularAccount7702 through an EIP-7702 delegation, which keeps working. No other signer or validation module is installed, so its signatures count only if ECDSA recovers the account itself. As real code its key stops counting and it cannot send: its ETH locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000#code) accepts a signature only if ECDSA recovers the stored signer, by default the account itself.
- [getFallbackSignerData](https://etherscan.io/address/0xa79692b65bad10d7d2fe9de309a646fbe311d6a2) returns the account itself: no other signer is stored.
- The [account](https://etherscan.io/address/0xa79692b65bad10d7d2fe9de309a646fbe311d6a2) holds 50.27 ETH of its own and has nonce 3.

## Reviewer notes

### Mechanism

EOA delegated to SemiModularAccount7702 since block 25,984,982. Fallback user operations and ERC-1271 checks call _checkSignature(fallbackSigner) (Base 125-128, 159-171). With no signer stored the signer is address(this) (7702 84-89); the slot is zero at the block. EOA-type signatures must recover that signer (183-184); CONTRACT_OWNER-type is refused when it is the account (190-191); bare ERC-1271 signatures are the same own-key check (7702 61-70, 106). The runtime route needs msg.sender == signer (145); native functions pass only the EntryPoint, the account or an installed direct-call validation (MAB 680-687). upgradeToAndCall reverts. As real code ecrecover returns nothing for the account and EIP-3607 stops it sending: its ETH locks. updateFallbackSignerData from the account itself succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 30,421 accounts delegate to this code.
- Ruled out: erc1271: CONTRACT_OWNER is refused for the account itself (190-191); the bare branch compares with address(this) (106).
- Ruled out: direct-path: the runtime route needs msg.sender == the account; execute from a plain address reverts.
- Ruled out: upgrade: upgradeToAndCall reverts (52-53); re-delegating is the action.
- Ruled out: breaks-by-itself: family replays under EIP-8151 alone succeed; the self-real-code run of 0xb6f642fe... is another account's invalid transaction, not cited.
- Ruled out: unused-implementation: a live account (nonce 3, 50.27 ETH); the other 30,421 accounts are their own rows.
- Ruled out: rotate-signer row here: no signer stored; a later one can call directly (220) or use ERC-1271 (193); proposed not-affected.
- Ruled out: conflict: filed card contract-0cfabe8a (same logic family) files this no-signer state as PQ-17; the reader's ruling puts it under this own-key notice.
- Ruled out: an installed module: none in blocks 25,984,982-25,986,981 or 25,990,000-25,991,999 (checks modwin, modwin2); the rest is a question.
- Ruled out: reader: the open question on installed modules is answered by the reader's scan of every log this account emitted from its delegation block 25,984,982 to 26,438,999 (2,000-block windows): none at all, so no validation or execution module was installed; the card cites the ValidationInstalled topic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 30,422 -> 30,421, every account on the delegate at block 26,438,999 (#3670).
