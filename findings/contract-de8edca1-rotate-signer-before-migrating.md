---
id: contract-de8edca1-rotate-signer-before-migrating
format: 2
title: Brighter Vault stops settling epochs if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  code: bytecode
  code_url: https://etherscan.io/address/0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a#code
  proxy_of: '0x1a8fc6f03458bf45fa217da1c4c583bfd1070488'
  copies: 1
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new trading PnL signer with setTradingPnlSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a8fc6f03458bf45fa217da1c4c583bfd1070488'
  says: the proxy runs the code of 0x1a8f…0488
  for:
  - evidence-1
- id: recover
  bytecode: '0x1a8fc6f03458bf45fa217da1c4c583bfd1070488'
  has: 604080515f808252602082018084528a905260ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: digest
  bytecode: '0x1a8fc6f03458bf45fa217da1c4c583bfd1070488'
  has: 5b604080514660208201523091810191909152606081018690526080810185905260a081018490525f9060c00160405160208183030381529060405280519060200120
  says: the signed digest is keccak of chain id, this address and three values
  for:
  - what
- id: compare
  bytecode: '0x1a8fc6f03458bf45fa217da1c4c583bfd1070488'
  has: 5b6001549091506001600160a01b03808316911614612e75576040516310c74b03
  says: the recovered address is compared with storage slot 1 and SignerMismatch is raised when they differ
  for:
  - evidence-1
  - what
- id: signer
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  fn: getTradingPnlSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the stored trading PnL signer is the owner's EOA
  for:
  - action
  - evidence-2
  - what
- id: mismatch
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  data: '0x0017eab80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041fb06ec2cc0962be5d5b365ab01ba07336d0ea1271fd6ece6f0560c79eba6fe8b4ddcd606da624823275151ff45f1a23aeea77f372071a92207e291c8d6a5e1b11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  reverts_with: '0x10c74b03'
  says: settleEpoch signed by another key reverts with SignerMismatch
  for:
  - evidence-1
  - what
- id: match
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  data: '0x0017eab80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041fb06ec2cc0962be5d5b365ab01ba07336d0ea1271fd6ece6f0560c79eba6fe8b4ddcd606da624823275151ff45f1a23aeea77f372071a92207e291c8d6a5e1b11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  override:
    '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: '0x5f65d414'
  says: with slot 1 set to the signing key, the same call passes the signature check and stops at EpochNotInSettlingState
  for:
  - evidence-1
  - what
- id: setter
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  data: '0xa856ee740000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: setTradingPnlSigner is refused to a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-ok
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  data: '0xa856ee740000000000000000000000000000000000000000000000000000000000000001'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: setTradingPnlSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the owner of the vault
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: owner-live
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  min: 1070
  says: the owner key has sent 1,070 transactions
  for:
  - notes
- id: no1271
  selector: '0x1a8fc6f03458bf45fa217da1c4c583bfd1070488'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: held
  call: '0x0bb200969b01c773504418756ef2113bf342fb7c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  is: 153146216821415177523
  says: the vault holds 153.15 USDb
  for:
  - notes
- id: shares
  call: '0xde8edca1edf3b901cb6601c9cc3cdbb35069b59a'
  fn: totalSupply()(uint256)
  is: 142952863588458693765
  says: 142.95 sUSDb shares exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-de8edca1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees, reading the unverified implementation''s bytecode: Brighter Vault settles epochs
    only on an ECDSA signature from the stored trading PnL signer; the live owner can replace it with setTradingPnlSigner;
    INFORMATIONAL notice. Correction: the author''s open question (whether another function writes the settled price)
    is answered by the refuter: only settleEpoch writes it after the signature check, besides the one-time initializer,
    so the question was dropped'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleEpoch compares the ecrecover result with slot 1 (compare, mismatch, match checks); the signer is the owner EOA, who can call setTradingPnlSigner (setter, setter-ok)."
  claims: "819b83c6acebe9625699930c609333e162b41357c5efaed8e95e2106b4c85015"
related: []
---

## What happens

This vault settles its epochs with settleEpoch, which needs an ECDSA signature from a stored trading PnL signer. If that signer's account moves to real code, settlement stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x1a8fc6f03458bf45fa217da1c4c583bfd1070488#code) recovers the signer with ecrecover and reverts with SignerMismatch unless it equals the stored signer.
- The [owner](https://etherscan.io/address/0x686103772635b9930529b4525685b1b2898c392d) is also the signer, and can replace the signer with setTradingPnlSigner.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x1a8f…0488 (EIP-1967 slot). settleEpoch(uint256,uint256,bytes) (selector 0x0017eab8) is restricted to the bot address (OnlyBot), checks the timestamp against the block time and a maximum difference, then hashes abi.encode(chainid, this, epochId, value, timestamp) (bytecode at 0x2dc0) and recovers it with OpenZeppelin's ECDSA (STATICCALL to precompile 1 with all remaining gas at 0x411b). The result is compared with the address in storage slot 1 (getTradingPnlSigner) and the call reverts with SignerMismatch (0x10c74b03) when they differ (0x2e44). A call signed by an arbitrary key reverts with SignerMismatch; the same call with slot 1 overridden to that key's address passes the signature check and reverts later with EpochNotInSettlingState. setTradingPnlSigner(address) is onlyOwner (OwnableUnauthorizedAccount for any other caller) and succeeds from the owner. Owner, signer, bot and fee receiver are the same EOA 0x6861…392d (no code, nonce 1,070) at the block. The vault holds 153.15 USDb (an unpriced token) against 142.95 sUSDb shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector (0x1626ba7e) and compares the recovered address directly with slot 1 (override call).
- Ruled out: A fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: Not in use: the vault has 142.95 sUSDb shares, holds 153.15 USDb, is at epoch 10 and is not paused at the block.
- Ruled out: Copies: the copies table lists only this proxy running the implementation; runs.tsv counts 2 proxies for it, the second was not identified and is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
