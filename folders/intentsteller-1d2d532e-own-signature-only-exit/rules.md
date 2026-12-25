# The card's pattern

## PQ-16: One's own ECDSA signature is the only way out

**Category:** migration-notice

**In words:** Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.

**Fixed by:** vouch

A contract holds a user's own funds (a stake, a deposit, an escrowed amount) or a right of that user (to raise a
dispute, to change a payee) and lets the user act only with an ECDSA signature that must recover to the user's own
address. Calling the function directly is not enough, and there is no ERC-1271 path. Under EIP-8151 the signature
stops recovering once the user's account has real code. A user who migrates before acting loses the funds or the
right, and nobody can act for it unless an administrator can. Acting before migrating avoids it; the contract itself
changes only by an upgrade or an administrator.

Under the amended text the user's account can vouch for its own signature from its code, in the transaction that
exits, so the way out stays open once its wallet does that. When someone else sends the transaction, the owner's sender
rule decides (`AGENTS.md`, "The amended text"). Not covered: an exit that someone else must submit and
that fails for good when they do not call the user's wallet first, one that also needs another party's signature that
party will not vouch for, or funds that arrive only by a 2,300-gas transfer that locks them (`AGENTS.md`, "Severity").

**Detection** (how a study finds it: search hints, not part of the definition): a function that moves a user's own balance, or exercises a user's right, where the recovered address
must equal the user named in the call or the caller, and no other function reaches the same effect. Confirmed by
replaying a real call with code at the user.

# The category rule (AGENTS.md)

### Categories of a protocol change (`breaks-at-activation`, `voided-by-migration`, `migration-notice`)

Decided by the study lead for the EIP-8151 study. First question: does the change break it by itself? A consequence that needs
a key holder to move its own account to code is the same as that holder no longer signing, which any holder can
already do; it is a migration notice, `INFORMATIONAL` whatever it would lock of that holder's own. When someone other
than that holder would lose funds or have them locked for good, and the amended text does not cover the card (it says
`unfixed`, or its pattern is PQ-41), the card keeps its pattern and is rated by the `CRITICAL` and `HIGH` rows below
(the owner, 2026-12-25). The ratings below apply to what the
change breaks with nobody acting (a gas cost), and to a signature another party already holds and acted on, which the
contract checks later on chain, so that its signer can void it by migrating (a payment voucher, a channel balance
proof, a DKG result, a fraud proof), or to a key revealed on chain that whoever learned it can void the same way (a
swap secret, a key an agent must publish). When the signer can already take back what that party relies on without
migrating (a channel past its timeout), migrating adds nothing: a migration notice. `patterns.md`, "Choosing between
patterns", picks the pattern.

| Rating | Rule |
|---|---|
| CRITICAL | No update path, and people who did nothing lose funds or have them locked for good: a wrong verdict pays or punishes someone, a party that relied on a signature loses, or nothing gets the funds out (the owner, 2026-12-25) |
| HIGH | People who did nothing would lose funds or have them locked for good, and only an update prevents it: an upgrade or a setting by a live admin or owner, or new software the team must ship first (the owner, 2026-12-25) |
| MEDIUM | No update path, and only the operator's own money is at stake; or the affected function dies but nothing is locked (an owner, admin, disband or rescue path still moves the money, or the contract holds none by design) |
| LOW | A simple update fixes it (a live admin or owner upgrade, a setting, a sender's gas limit) and no funds are lost or locked for good without it, or the same act stays open to the affected party by another path (the owner, 2026-12-25) |
| INFORMATIONAL | Breaks only if a key holder moves its own account to code, and only that holder loses by it. The finding says what to do first (rotate the key, upgrade, move the funds out, exit, enter); `impact` says what happens if the holder migrates unprepared (the owner, 2026-12-25) |

A gas amount fixed in the code (pattern PQ-14) with no update path is `CRITICAL` whatever the contract holds or locks
today: nobody can know whether value arrives later, and the function is dead for good. With an update path it is
`HIGH` when funds would be lost or locked without the update, else `LOW`. The `MEDIUM` row does not apply to it.
Under the amended text this rating applies only to a card that says `unfixed`: a wrong verdict, or a function whose
only sender is not the one who loses (an oracle's callback), so that nobody who loses can warm the signer. An amount
of 3,000 gas or more passes once the signer is warm, so a function that stops for its own sender is covered ("The
amended text", below). (The owner, 2026-12-25.)

**The amended text** (ethereum/EIPs at `aa898f9d7fb96663cb153d90f97319749a0bffa0`; the study's replays and most cards
were made against `8194528a`) changes two things, and no contract:

- The price. A recovery costs 2,800 gas, plus 200 when the recovered address is already warm (3,000, today's price)
  and plus 3,100 when it is cold (5,900). A call that gives the precompile a fixed 3,000 or 3,072 gas, or a
  transaction with no gas to spare, works as today once whoever sends the transaction warms the signers: an access
  list, or in a frame transaction an earlier frame. Cold, it still runs out of gas.
- The vouch. An account with real code makes `ecrecover` return its address for one signature by writing a slot of
  its own transient storage. Only its own code can write it, it holds to the end of the transaction (of the frame, in
  a frame transaction), and it exists only where that code has run first: once it is set, any contract's check of
  that signature passes, whoever sent the transaction (the reference implementation's tests run this:
  ethereum/execution-specs#4152). No wallet vouches today.

Both need someone to act in every transaction. So the amended text covers a card only when the one who has to act is
the one who would lose. Ask: **who loses, and is it the one who sends the transaction (and can warm the signer) or the
one whose account vouches?** `patterns.md` marks the patterns it covers (`Fixed by`): fixed gas and gas limits (PQ-14,
PQ-18) by a warm signer; a holder's own signature (PQ-16, PQ-17, PQ-19, PQ-21) by a vouch. Their cards are in
`fixed/` ("A finding"). A card of such a pattern stays in `findings/`, rated as above, when it says why in `unfixed`:

| `unfixed` | The amended text does not cover it because | For example |
|---|---|---|
| `third-party` | someone else loses, or the one who acts gains from the failure: the sender leaves the signer cold, or the signer does not vouch | A fraud proof that reads a failed recovery as a fact; a contract that reads an empty answer as its unset owner |
| `no-signature` | what locks is not a signature check | ETH that leaves only by a 2,300-gas push that someone other than the holder sends and does not lose by its failure, or only to receive code that cannot take the stipend even when warm |
| `no-vouch` | the check runs where the signer's code cannot have run first, or where nobody can warm the signer, or a user's own signature is checked in a call that only a set party who loses nothing by its failure sends | An EIP-8141 `VERIFY` frame (it starts with no vouch, and the public mempool's rules let nobody warm a signer other than the sender before it); a bundler's validation of a signer that is not the sender; an arbitrator's release on a user's signature |

The owner's rulings of 2026-12-23 settle three questions on this:

- **Coverage asks whether the fix reaches the transaction that checks the signature, never what is lost.** What is lost
  sets `impact`. A mint, claim or purchase that a user sends on a project's or an operator's signature is
  `third-party` when no direct call replaces that key, even when nothing but the refused act is at stake: the user
  cannot make that key vouch. A key that a direct call replaces, behind a plain caller check, is covered (PQ-17).
- **A user's own signature in a call someone else sends** is `no-vouch` only when the sender is a set party that loses
  nothing if the check fails (an admin, an arbitrator, a relayer role). A sender who loses by it calls the user's wallet
  first in the same transaction, so its vouch is set: covered. That is a buyer or a taker, or an operator whose side
  earns a fee or a payment from the call, on the sending account or on another (IDEX v1's fees go to a fee account). An
  arbitrator who chooses the outcome stays a set party, also when one outcome pays it a fee: a user cannot count on it.
- **A holder who bundles its own ERC-4337 operation is its sender**: its wallet vouches first, so its own signature is
  covered, on every EntryPoint that takes `handleOps` from a caller with code (v0.6, v0.7 and v0.8; v0.9 refuses one).
  The signer of someone else's operation (a paymaster's verifier) is not its sender: that check is `no-vouch`, also
  when the users who lose the sponsorship could not make its key vouch.

The other patterns of EIP-8151 are not covered at all: the signer decides and someone else loses (PQ-15, PQ-22,
PQ-23, PQ-35), the account's own logic, as deployed, never vouches (PQ-20), or no signature is involved (PQ-26).

A simple update is a change to the contract itself, or to the contracts that trust it: an upgrade or a setting
(study lead, 2026-11-25). When the fix needs new software from the team first, such as a new proof program and prestate,
it is not a simple update. The card does not judge how hard that is, and the fix must ship before the fork. A wrong
verdict that loses others' funds is then `HIGH` while the team can still switch what it trusts, and `CRITICAL` when
nobody can. When only the system's own permissioned actors can bring that verdict about (a permissioned dispute game,
where only the chain's proposer and challenger may play), it is `MEDIUM`.

A key that has never sent a transaction is presumed live; an admin is unable to act only when that is shown (zero or
dead address, renounced, a contract with no way to call). For a migration notice, a 2,300-gas transfer (`transfer`,
`send`) that is the holder's only ETH exit, every other path needing its signature, makes `impact` `funds-locked` only
when someone other than the holder sends the transaction that pushes it and does not lose by its failure, or when the
card names receive code that cannot take the stipend even when warm (code that writes storage or forwards value). A
holder's own withdrawal runs the holder's code first, or warms it with an access list, and a wallet that only
forwards to its implementation then takes the stipend (the owner, 2026-12-19, #3455).

One finding describes one address in use. A row whose address is not in use (an implementation never used alone, a
retired copy) is not affected there; each copy in use is its own finding. Except PQ-20: the delegate's one card stands
for every account on it (the owner, 2026-12-23). A removal that rests on the address not being
in use, or on its own state (a key unset, a sale ended), says nothing of the other addresses that run the same code: it
names the live ones (the study's family members, or `tools/copies.py`'s list) and adds one row, for the live one that
holds the most, or says that none is live (`review/README.md`, step 5 of the loop; #4064). What an address holds and whether anything
calls it decide neither whether it has a finding nor its rating: an address that holds nothing and that nothing
called is filed like any other (the owner, 2026-12-07: "file everything we find").
One exception (the owner, 2026-12-10): a row of the two notice issues (PQ-17, PQ-19) whose code has no verified
source anywhere and that shows no use at the block is set aside unreviewed and listed in
`studies/eip-8151-impact/results/not-reviewed.tsv`, neither a finding nor cleared, until its code has verified
source (`review/README.md`, "A fourth recipe").

## Categories

What a reader sees. The card shows the name in quotes; `<change>` is the change the study examines.

- **quantum-exposure** ("Forgeable by a quantum computer"): someone with a quantum computer could forge a signature
  or proof this contract trusts, on today's chain.
- **classical-exposure** ("At risk without a quantum computer"): what this contract trusts rests on a curve or key
  size that gives less security than Ethereum's own account keys even without a quantum computer, or that the
  December 2026 advisories single out: pairing curves (BN254, which the Ethereum Foundation advised on 2026-12-06 to
  treat as insecure against classical attackers, and BLS12-381 with the KZG ceremony), P-256 and RSA. Large classical
  computing may be enough to forge it; a quantum computer would be.
- **breaks-at-activation** ("Breaks when <change> goes live"): works today and fails for everyone the day the change
  activates, with nobody doing anything.
- **voided-by-migration** ("Breaks when another party migrates"): a signature someone already relies on stops
  counting if its signer moves its account to real code, or a key revealed on chain stops counting once whoever
  learned it gives its address code.
- **migration-notice** ("Check before you migrate"): works until a key holder moves its own account to real code;
  that key then stops counting here, so the holder acts first. `INFORMATIONAL` for the holder's own loss; when someone
  else would lose funds or have them locked for good and the amended text does not cover the card (it says `unfixed`,
  or the pattern is PQ-41), it is rated by `AGENTS.md`'s `CRITICAL` and `HIGH` rows (the owner, 2026-12-25).

"Real code" is contract code. Under EIP-8151 an account that holds an EIP-7702 delegation still signs as before; only
an account with real code stops counting.

**The amended EIP-8151.** The patterns below describe EIP-8151 as the study pinned it (`8194528a`). Its text has
changed since (ethereum/EIPs at `aa898f9d7fb96663cb153d90f97319749a0bffa0`): an account with real code can vouch for
one signature from its own code, and recovering a warm address costs today's 3,000 gas (5,900 cold). A pattern those
two amendments cover has a `**Fixed by:**` line: `warm-signer` (whoever sends the transaction warms the signers) or
`vouch` (the signer's own account vouches, in the same transaction). Its cards are in `fixed/`, except those that say
`unfixed` and why (`AGENTS.md`, "Severity"). A pattern with no such line is not covered.

## Choosing between patterns

Decide by the code and the state at the finding's block, and say in the finding, with a check, the state that
decided. A path is closed for good only when no function and no live key can open it again (an unpause, a setter, an
upgrade); a contract that could be restarted keeps its finding and says it is dormant. A key left unset, or held by an
account with real code (not a delegation), cannot sign here today: unless a live key can set another, its path is
closed.

For EIP-8151 (PQ-14 to PQ-23, and PQ-35), in this order:

0. The contract answers another chain's recovery with this chain's precompile and keeps the answer, for a later
   step that decides a dispute about that chain (a fault-proof preimage oracle): PQ-22.
   An ERC-4337 entry point, which re-checks on chain the validations a bundler simulated, so that one signer taking
   code voids every pending operation that recovers it: PQ-23.
   The value the contract checks is a secret revealed in the same call (a scalar whose address `ecrecover` computes as
   curve arithmetic and compares with a commitment), so whoever sees the secret can give that address code first:
   PQ-35, whoever signed anything else on the path.
1. Something fails with nobody migrating: a gas amount fixed in the code is PQ-14; a real transaction that fails only
   on its sender's gas limit is PQ-18.
2. Another party already holds a signature and has acted on it in a way it cannot undo (a service delivered against a
   voucher, a channel state it relies on instead of disputing, a submitted result, a fraud proof), and the contract
   checks that signature later, on chain: PQ-15. One on-chain check is enough; the first step can be off chain. A
   signature checked in the same call that uses it (a permit, a quote, a relayed call) is not this. Nor is it PQ-15
   when, at the block, the signer can already take back what that party relies on without migrating (a channel whose
   timeout has passed, so that the signer alone withdraws the balance; a voucher the signer can cancel): migrating
   then adds nothing, and it is a notice below.
3. Otherwise a key holder loses something only by moving its own account to real code: a migration notice, chosen by
   the code, whatever the holder would lose:
   - if the holder can still do the same act by a direct call (approve beside a permit, a Safe owner's approveHash):
     PQ-19;
   - else by what the code compares the recovered address with: a stored key, an immutable or a constant (a signer,
     an operator, a signer set, a wallet's owners), PQ-17; the user named in the call or the caller, PQ-16 when that
     releases the user's own funds or rights and PQ-21 when it only lets the account enter or register; the address
     the code runs at (an account's own logic, such as EIP-7702 delegate code), PQ-20.
   A `msg.sender == tx.origin` gate is not a loss by itself and is not filed on its own: under EIP-8141 an account with
   code sends its own frame transaction and is `tx.origin`, so the gate locks out only an account that acts through a
   relay (an ERC-4337 bundler), and the act stays open by a direct call (PQ-19 when a signed path beside it is lost).
   A 2,300-gas transfer that is the holder's only exit is PQ-26 when the holder's own exit is gated by the caller's
   code size, and PQ-16, PQ-19 or PQ-21 (with their 2,300-gas clause) when a signature is checked on the path. PQ-40
   is only for a payout with neither.
4. Then, for a pattern with a `Fixed by` line: whether the amended text covers this contract. Who loses, and is it
   the one who sends the transaction (and can warm the signer) or the one whose account vouches? If not, the card
   says `unfixed` (`AGENTS.md`, "Severity") and stays a finding.

For a user's signature exposed to a quantum computer, by the order of the checks on its path:

- the signer's code is checked first and ERC-1271 gets the full signature: PQ-13 (not affected); it gets only
  `(v, r, s)`: PQ-3;
- ECDSA is tried before ERC-1271, or the signer picks the scheme: PQ-2;
- ECDSA only: PQ-1.

When functions differ, the finding names the most exposed path (ECDSA only, then ECDSA first). For keys that sign
for others: one key that authorises value (quotes, claims, sponsorship, vouchers) is PQ-4; a set of keys with a
threshold that attests a message, a price or a report is PQ-5; the owner keys of a wallet that holds its own assets
are PQ-12, whatever its threshold.

Each pattern has a **Category**, an **In words** line for readers and **Detection** notes (how a study finds it).
Exposure patterns also have a **Trigger** (what a quantum attacker must break).

## PQ-1: User signature checked with ECDSA only

**Category:** quantum-exposure

**In words:** Accepts a user's signature only in today's scheme (ECDSA), which a quantum computer could forge to act for that user.

**Trigger:** user-key

A user's offline signature (EIP-2612 `permit`, DAI-style permit, EIP-3009, signed orders, meta-transactions) is
accepted only through `ecrecover`. A new post-quantum account cannot use the path at all. For an address that later
migrates its own authorisation, the old ECDSA key keeps signing here; only EIP-8151 (with real account code) or moving
the funds to a fresh address stops that.

**Detection:** `ecrecover` calls in the precompile trace; verified source with `ecrecover`/`ECDSA.recover` and no
`isValidSignature` call on the path.

## PQ-2: ECDSA tried before ERC-1271, or the signer chooses the scheme

**Category:** quantum-exposure

**In words:** Accepts newer signatures but still also accepts today's (ECDSA) ones, which a quantum computer could forge.

**Trigger:** user-key

The contract accepts contract signatures (ERC-1271), so post-quantum accounts can use it, but it still tries
`ecrecover` first for 65-byte signatures (older OpenZeppelin `SignatureChecker`, Seaport), or lets the signer pick
ECDSA. A migrated address stays forgeable with its old key.

**Detection:** verified source; `tryRecover` before `isValidSignature`, or a signature-type flag.

## PQ-3: ERC-1271 path limited to 65-byte signatures

**Category:** quantum-exposure

**In words:** Passes only short, old-style signatures to smart accounts, so accounts with post-quantum keys cannot use it.

**Trigger:** none (liveness)

The contract forwards only `(v, r, s)` to ERC-1271, so a post-quantum signature (0.7–17 KB) cannot reach the
account. Post-quantum users are locked out of the path; nothing is forgeable beyond the account's own key.

**Detection:** verified source; interfaces taking `uint8 v, bytes32 r, bytes32 s`.

## PQ-4: One operator ECDSA key authorises value

**Category:** quantum-exposure

**In words:** Trusts one operator's signing key to move value; a quantum computer could forge that key.

**Trigger:** operator-key

A single secp256k1 key signs quotes (RFQ, PMM), cosigns orders, approves sponsorship (paymasters), vouchers,
signed mints or claims, or relayed actions. The key has signed on-chain, so its public key is known. Rotating the key
does not help; the contract must verify a different scheme.

**Detection:** `ecrecover` against a stored signer; `setSigner`-style admin functions.

## PQ-5: Committee of signers attests a fact

**Category:** quantum-exposure

**In words:** Trusts a group of signers, such as a bridge or oracle committee; forging enough of their keys fakes its messages.

**Trigger:** committee-keys

An m-of-n set of secp256k1 keys attests a cross-chain message, a price or a report (bridge guardians and attesters,
LayerZero DVNs, oracle networks). Forging m keys releases or mints whatever the attestation controls.

The committee's keys may be in another pre-quantum scheme the contract verifies in its own code rather than through
`ecrecover`: a foreign chain's validator set signing with Ed25519, checked by a Solidity Ed25519 verifier, gates a
bridge the same way (the NEAR Rainbow Bridge checks NEAR block producers' Ed25519 signatures with its own
`Ed25519.check`). Forging the quorum's keys in whatever scheme fakes the attestation, and no change to the contract
alone switches the scheme: the signers, often another chain, must move to post-quantum keys. A committee whose
aggregate is a pairing-curve BLS signature is PQ-6 instead; a single operator key is PQ-4.

**Detection:** loops of `ecrecover` against a signer set and a threshold, or a Solidity verifier of another scheme (an
Ed25519 verify) run over a validator or signer set.

## PQ-6: BLS aggregate signatures

**Category:** classical-exposure

**In words:** Trusts a committee's combined (BLS) signature, which a quantum computer could forge.

**Trigger:** committee-keys

A committee's aggregate BLS signature (BN254 or BLS12-381) is verified with a pairing check. BLS secret keys follow
from public keys, so any quorum can be forged.

**Detection:** pairing precompile calls with aggregate-key checks; EigenLayer `BLSSignatureChecker` and similar.

## PQ-7: SNARK verification over a pairing curve

**Category:** classical-exposure

**In words:** Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.

**Trigger:** trusted-setup

Groth16, PLONK, fflonk, Halo2-KZG and Honk verifiers on BN254. The trusted-setup trapdoor follows from its public
parameters, so proofs of false statements verify: a rollup's state root, a privacy pool's withdrawal, a bridge's
light-client update. Most verifiers are standalone contracts the consumer can repoint; the replacement is a
hash-based (STARK/FRI or WHIR) verifier at several times the gas.

**Detection:** `ecadd`/`ecmul`/`ecpairing` precompile calls; BN254 field constants in bytecode.

## PQ-8: KZG blob commitment opening

**Category:** classical-exposure

**In words:** Relies on blob data commitments (KZG) whose setup a quantum computer could break.

**Trigger:** trusted-setup

The point-evaluation precompile (0x0a) opens EIP-4844 blob commitments under the KZG ceremony's setup. Blob data
availability as such has no post-quantum replacement without an Ethereum protocol change; a rollup whose contracts can
fall back to calldata data availability (switchable by its admin) can leave KZG without one, at higher cost.

**Detection:** `pointEval` precompile calls.

## PQ-9: P-256 passkeys

**Category:** classical-exposure

**In words:** Accepts passkey (P-256) signatures, which a quantum computer could forge.

**Trigger:** user-key

WebAuthn / passkey signatures on secp256r1, through the 0x100 precompile or a Solidity verifier. Post-quantum
(ML-DSA) passkeys exist but need a different on-chain verifier.

**Detection:** `p256verify` calls; P-256 modulus in `modexp` calls; P-256 constants in bytecode.

## PQ-10: RSA identity signatures

**Category:** classical-exposure

**In words:** Trusts RSA signatures from an outside issuer (email, passport, identity), which a quantum computer could forge.

**Trigger:** issuer-key

RSA signatures from an off-chain issuer (DKIM, JWT, passports, KYC providers) verified with `modexp`. The issuer
must move to post-quantum keys before the contract can.

**Detection:** `modexp` with a 1024-bit or larger modulus.

## PQ-11: secp256k1 algebra (VRF, Schnorr)

**Category:** quantum-exposure

**In words:** Uses elliptic-curve maths for randomness or group signatures; a quantum computer could pick the result or sign for the group.

**Trigger:** operator-key

`ecrecover` or `modexp` used as a curve-arithmetic gadget: ECVRF randomness (Chainlink VRF), Schnorr or FROST
threshold signatures. Forging the key lets an attacker choose randomness or sign as the group. The same signatures
on a pairing curve's group (BN254, BLS12-381) are PQ-31.

**Detection:** `ecrecover` plus secp256k1-field `modexp` in one contract.

## PQ-12: Wallet owners are ECDSA keys

**Category:** quantum-exposure

**In words:** A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.

**Trigger:** owner-keys

A multisig or smart account (Safe, custody wallets, ERC-4337 accounts, EIP-7702 delegates) is controlled by
secp256k1 owner keys. The fix is owners moving to post-quantum signers: in place where the wallet supports contract
owners or modules, by moving funds where the signer set is fixed.

A wallet whose recovery, or a module it has enabled, is authorised by a separate ECDSA key set that can replace the
owner or move funds stays takeable after its owner moves to a post-quantum signer. A social-recovery guardian path
that disallows the owner's signature (Argent `executeRecovery`, Loopring `recover` with the owner not allowed, a Safe
recovery module's `finalizeRecovery`, often permissionless after a grace period), or an allowance or session-key
module that lets a configured key spend, is a side authority a quantum computer forges in place of the owner: it
seizes the owner role or drains the wallet without ever forging the migrated owner. So migrating the owner alone does
not protect such a wallet; the fix must also remove or migrate that side authority (set a post-quantum or contract
guardian and drop the ECDSA ones, disable the module), and a card's action says so.

**Detection:** Safe and ERC-4337 selectors; `ecrecover` over an owner set.

## PQ-13: Account code checked before ECDSA (not affected)

**Category:** quantum-exposure

**In words:** Asks smart accounts to check their own signatures first, so an account that moved to post-quantum keys is safe here.

**Trigger:** none

The contract asks whether the signer has code and, if so, verifies through ERC-1271 with the full signature; only
code-less addresses go to `ecrecover` (current OpenZeppelin `SignatureChecker`, Solady, Permit2). An account that
migrates to post-quantum authorisation with real code is not forgeable here, and a code-less address was only ever as
safe as its own key. Recorded so these contracts are not counted as exposed. If the ERC-1271 call passes only
`(v, r, s)`, it is PQ-3 instead.

**Detection:** verified source; `code.length > 0` (or `extcodesize`) checked before `ecrecover`, and the full signature
passed to ERC-1271 (only `(v, r, s)` makes it PQ-3).

## PQ-14: Fixed or capped gas on the way to `ecrecover`

**Category:** breaks-at-activation

**In words:** Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.

**Fixed by:** warm-signer

The contract gives the `ecrecover` precompile a literal amount of gas, or caps the gas of a call that reaches it.
Under EIP-8151 as the study pinned it, a recovery that succeeds costs 3,200 gas when the recovered address is warm and
6,100 when it is cold, instead of 3,000. A call that is given less fails for every valid signature. What follows
depends on the code: a revert, so that the function is dead; or a wrong verdict, when the code reads "no address came
back" as a fact. No account has to migrate for this: it starts on the day the change is active.

The amended text charges 3,000 gas warm and 5,900 cold. A call that gives 3,000 gas or more passes once the recovered
address is warm, which whoever sends the transaction arranges (an access list, or an earlier frame of a frame
transaction), and still runs out of gas cold. So a function that only stops is fixed by its senders. A wrong verdict
is not: whoever gains from it sends the transaction and leaves the signer cold (`unfixed: third-party`).

**Detection:** bytecode: the gas operand of a call to address `0x01` folds to a constant below 6,100 (below 5,900
under the amended text); traces: the same gas forwarded to `0x01` in unrelated transactions. Confirmed by replaying a
real transaction with the new price.

## PQ-15: A signature checked again after others relied on it

**Category:** voided-by-migration

**In words:** Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.

A party signs once. Later, when someone else has already acted on that signature, the contract recovers it: to
approve a group's result, to judge a challenge against it, to pay a seller who has already delivered. The first step
can be off chain: a voucher or a channel state that another party holds and acted on counts like a signature checked
on chain before, and one on-chain check, when that party redeems or answers, is enough. A signature checked in the
same call that uses it (a permit, a quote) is not this pattern. The later check reads the signer's account code at
that time. Under EIP-8151 it returns no address once the signer's account has real code, so a signature that was
valid when others relied on it fails afterwards. The loss falls on whoever relied on it: an honest submitter is judged
malicious, a seller who delivered is not paid while the buyer gets a refund, a payee's voucher no longer pays. The
signer can cause this on purpose by migrating between the two steps. Unlike PQ-14, nothing happens on activation day;
it starts when a signer's account takes real code. When the signer can already take back what the other party relies
on without migrating, migrating adds nothing: a migration notice ("Choosing between patterns"). The vouch of the
amended text does not help the party that relied: only the signer's own code can vouch, and here the signer gains
when the check fails.

**Detection:** the same signer's signature relied on at one step and checked on chain at a later one (lock and
settle, submit and approve or challenge, a voucher redeemed, a channel state disputed), often with a fallback when
the later check fails (a refund, a rejection, a punishment). Confirmed by replaying the later step with code at the
signer.

## PQ-16: One's own ECDSA signature is the only way out

**Category:** migration-notice

**In words:** Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.

**Fixed by:** vouch

A contract holds a user's own funds (a stake, a deposit, an escrowed amount) or a right of that user (to raise a
dispute, to change a payee) and lets the user act only with an ECDSA signature that must recover to the user's own
address. Calling the function directly is not enough, and there is no ERC-1271 path. Under EIP-8151 the signature
stops recovering once the user's account has real code. A user who migrates before acting loses the funds or the
right, and nobody can act for it unless an administrator can. Acting before migrating avoids it; the contract itself
changes only by an upgrade or an administrator.

Under the amended text the user's account can vouch for its own signature from its code, in the transaction that
exits, so the way out stays open once its wallet does that. When someone else sends the transaction, the owner's sender
rule decides (`AGENTS.md`, "The amended text"). Not covered: an exit that someone else must submit and
that fails for good when they do not call the user's wallet first, one that also needs another party's signature that
party will not vouch for, or funds that arrive only by a 2,300-gas transfer that locks them (`AGENTS.md`, "Severity").

**Detection:** a function that moves a user's own balance, or exercises a user's right, where the recovered address
must equal the user named in the call or the caller, and no other function reaches the same effect. Confirmed by
replaying a real call with code at the user.

## PQ-17: A trusted signer key its holder must rotate, or a new deployment replace, before migrating

**Category:** migration-notice

**In words:** Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.

**Fixed by:** vouch

The contract accepts a signature only from a key it trusts: one stored and replaceable by a function, replaceable
only by an upgrade, or fixed in its code at deployment. A wallet's signer set, an operator that signs quotes, claims
or withdrawals. Under EIP-8151 that key stops working once its account takes real code. Where a function can replace
the key, its holder only has to rotate before migrating; otherwise the wallet locks or the service stops for everyone
who depends on it, until an upgrade or a new deployment.

Under the amended text the key's account can vouch for each signature from its own code, in the transaction that uses
it. A wallet with a fixed list of owners stays usable by owners that migrated, once their wallets vouch and whoever
sends the transaction calls them first; this is the case the amendment was written for. A key that a function can
replace on a direct call, behind a plain caller check, was never lost for good: whoever may call that function
rotates it, before or after the migration, and the vouch is a second way that needs the transaction to call the
signer's wallet first. Not covered: code that takes an empty answer for a match, so that anyone passes once the key's
account has code; or a failed check that costs someone who cannot make the signer vouch.

The owner's rulings of 2026-12-19 (#3442, #3437) apply this to services that sign for their users:

- Users who submit the key's signatures (a voucher, a claim, a bridge message) cannot make that key vouch. When the
  key is fixed in the code, replaceable only by an upgrade, or replaced only by signatures of the keys it replaces,
  the card says `unfixed: third-party`, and names the upgrade path when there is one. That holds for a refused mint,
  claim or purchase too, even when nothing but the refused act is at stake: what is lost sets `impact`, not the
  coverage (the owner, 2026-12-23).
- When only the signers or their operator can send the transaction that pays (the card shows that caller gate), or
  the money is the operator's own, the signers vouch in their own transaction: covered.
- A payout by a 2,300-gas transfer to a recipient the signers name in what they sign does not lock: they can name an
  account that takes it.

**Detection:** the recovered address is compared with a stored value (and the function that writes it, if any), an
immutable, or a constant. Confirmed by replaying a real call with code at the signer.

## PQ-18: Gas limits chosen before the price changes

**Category:** breaks-at-activation

**In words:** A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.

**Fixed by:** warm-signer

A transaction or a signed operation carries a gas limit chosen for today's price: a sender with no margin, a relayer's
fixed limit, an ERC-4337 verification limit the user signed. Under EIP-8151 each recovery costs up to 3,100 gas more,
and such a limit fails on activation day although the contract is unchanged. Whoever sets the limit fixes it; a signed
limit needs a new signature.

Under the amended text a recovery costs nothing more when the recovered address is warm, and 2,900 more when it is
cold. A sender that warms the signers pays for the access list and needs no more gas for the recovery, and a limit
signed inside the transaction holds again.

**Detection:** a real transaction that fails under EIP-8151 as sent and succeeds with a higher gas limit.

## PQ-19: A signed shortcut that a migrated signer loses

**Category:** migration-notice

**In words:** A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.

**Fixed by:** vouch

A user can act through an ECDSA signature (a permit, a signed order, a relayed call) and the same act stays open by a
direct call. Under EIP-8151 a user whose account has real code loses the signed path and keeps the direct one. Nothing
is locked; gasless and relayed flows stop for that user.

Under the amended text the signed path works again for an account whose wallet vouches in the transaction that uses
the signature, and the direct call was never lost. When someone else sends the signed call, the owner's sender rule
decides (`AGENTS.md`, "The amended text"). Not covered: funds behind either path that leave only by a
2,300-gas transfer that locks them (`AGENTS.md`, "Severity"; `unfixed: no-signature`).

**Detection:** a function whose recovered address must equal a named user, next to a direct function for the same
act.

## PQ-20: Account logic that accepts only the account's own key

**Category:** migration-notice

**In words:** An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.

EIP-7702 delegate code that authorises an action only when the recovered address is the account itself. As a 7702
delegation it keeps working: EIP-8151 exempts delegation indicators. An account that takes this logic as real code
can no longer authorise anything through it, and an account with code cannot send transactions (EIP-3607), so what it
holds is locked. The account avoids it by keeping the delegation, or by moving to logic with another key. A card's
`impact` is what the holder loses by migrating unprepared: `funds-locked` when the account holds value, even where
EIP-3607 alone would already stop its transactions (the owner, 2026-12-07). The vouch of the amended text does not
help: only the account's own code can write it, and this logic, as deployed, never does. Logic that vouches is other
logic, which is what the card already tells the holder to move to. One card per delegate address: its `copies` are the
accounts that delegate to exactly that address, never those that delegate to another address with the same code (the
owner, 2026-12-23).

**Detection:** the recovered address is compared with the address the code runs at, and no stored key or ERC-1271
path stands beside it. Confirmed by replaying a real transaction with the delegate's code placed at the account.

## PQ-21: Entry only by one's own signature

**Category:** migration-notice

**In words:** Joining or registering needs the account's own signature; an account with real code can no longer join.

**Fixed by:** vouch

Registering, joining or placing an order requires an ECDSA signature of the entrant, and no direct call does the same.
Under EIP-8151 an account with real code can no longer enter. Nothing it already holds is affected.

Under the amended text an account whose wallet vouches for its signature in the same transaction can enter again. When
someone else sends the signed call, the owner's sender rule decides (`AGENTS.md`, "The amended text"). Not covered:
funds it already has there that leave only by a 2,300-gas transfer that locks them (`AGENTS.md`, "Severity";
`unfixed: no-signature`).

**Detection:** a function whose recovered address becomes the participant, with no function that registers the caller.

## PQ-22: Another chain's recovery answered by this chain's precompile

**Category:** voided-by-migration

**In words:** Answers another chain's signature checks with this chain's precompile; once a signer has real code here, a dispute about that chain can be decided wrongly.

A fault-proof system replays another chain's execution step by step when a claim about it is disputed. When that
execution recovers a signer, the system does not compute the recovery itself: it calls this chain's `ecrecover`
precompile with the same input and keeps the answer, which the dispute's last step reads. Under EIP-8151 the
precompile's answer depends on the recovered address's code on this chain, which the other chain never saw. Once
that address has real code here, the kept answer is empty, while the other chain's execution got the address. The
last step then disagrees with the honest execution: an honest claim loses its dispute, and a false one (for example a
withdrawal that never happened) can be defended. Anyone can trigger it: a key whose public key is known recovers from
an input anyone can build, so the trigger is any address with real code on this chain, including the attacker's own.
Who can play the dispute game decides who can use it: anyone in a permissionless game, only the chain's proposer
and challenger in a permissioned one. The fix is in the proof program (stop answering `ecrecover` with the
precompile), which needs a new prestate and new game implementations, shipped before the fork. Rated by the rule
for a fix that needs new software ("Severity" in `AGENTS.md`).

**Detection:** a function that calls a precompile address taken from calldata and stores the answer, found by a
static flag on the call site and confirmed by a call aimed at `0x01` with a recovery for a known key, on chain state,
with nothing sent; the systems that rely on it found from the dispute game factories (`DisputeGameCreated`, the
registered implementations, `vm()`, `oracle()`). Confirmed by loading one recovery with and without code at the
signer: the kept answer is the address, then empty.

## PQ-23: Validations a bundler relied on, voided for many operations at once

**Category:** voided-by-migration

**In words:** Re-checks signatures a bundler already simulated; one signer taking real code voids every pending operation that recovers it.

ERC-4337 bundlers simulate each operation's validation before they put it in a bundle. They rely on ERC-7562, which
allows precompiles in validation because they read no state, and which bounds how many pending operations one state
change can invalidate by limiting what storage validation may read. Under EIP-8151 `ecrecover` reads the code of the
recovered address, an address outside the operation's storage that no rule tracks. One transaction that gives a
shared signer real code (the owner of many accounts, a paymaster's signer, or an attacker's key that many attacker
accounts recover) voids every pending operation that depends on it. The entry point checks validation again on chain
and reverts the whole bundle on the first failure, so a bundle that carries one of them fails and the bundler pays.
No ERC-7562 rule charges anyone for it. The fix is in bundler software and in ERC-7562 (track each recovered address
as a dependency and limit how many pending operations share one), shipped before the fork. Rated by the rule for a
fix that needs new software ("Severity" in `AGENTS.md`).

**Detection:** traced validation frames of an entry point that call `0x01`, grouped by the address recovered;
confirmed by replaying a real bundle with code at a signer that several of its operations recover: today and with a
7702 delegation the bundle passes, with code it reverts.

## PQ-24: User signature verified in the contract's own code

**Category:** quantum-exposure

**In words:** Checks a user's signature with its own curve maths, not Ethereum's built-in check; a quantum computer could forge it, and no protocol fix reaches it.

**Trigger:** user-key

The contract verifies a user's elliptic-curve signature (on secp256k1: ECDSA, Schnorr, a ring signature; or ECDSA on
another curve that is not pairing-friendly, such as the Stark curve) with curve arithmetic in its own code or in a
library contract it calls, never through the `ecrecover` precompile, and the signature releases or moves that user's
funds or rights. A quantum computer recovers the key from the public key the contract stores or that has signed on
chain, and acts as the user. Unlike PQ-1 and PQ-2, the check never reaches the precompile, so no change to
`ecrecover` (EIP-8151 included) touches it: a migrated account's old key keeps working here, and a key that is not an
Ethereum account at all (a mixer's one-time key, a Bitcoin key) is exposed for as long as the contract accepts it.
Unlike PQ-11, the key is a user's and it authorises that user's own funds or rights, not randomness or a group's
statement. A wallet's owner keys verified this way stay PQ-12, whatever the scheme; P-256 signatures are PQ-9, and
signatures on a pairing-friendly curve's group are PQ-31. The fix is a new contract or an upgrade with a post-quantum
scheme, or the users acting first (withdrawing, rotating).

**Detection:** the curve's constants in the runtime code (for secp256k1 the generator and the field prime, often
pushed as `PUSH5 0x01000003d0 NOT`; for the Stark curve its prime 2^251 + 17·2^192 + 1) with no call to address
`0x01` on the path, or a call to a library contract that holds them; then verified source or a decompilation showing
the signature check on a path that moves value or rights. P-256 signatures are PQ-9; signatures on a pairing-friendly
curve's group are PQ-31.

## PQ-25: Validator data checked against today's BLS-era format

**Category:** breaks-at-activation

**In words:** Checks validators against today's beacon-chain format (BLS keys, eight-field records), which the switch to post-quantum validator keys changes.

The contract proves facts about validators against a beacon block root (EIP-4788) or builds deposit data itself, and
it hard-codes the format the consensus layer uses with BLS. It rebuilds or addresses a validator record as eight
fields with the 48-byte BLS public key first and the withdrawal credentials second; it keys validators by the hash of
that 48-byte key, or by a key it stored before; or it checks a BLS deposit signature. EIP-8530 (ethereum/EIPs at
`94433ac718cc93de3a0cc1ce674c019ccd4d1d5f`; consensus-specs `specs/_features/pq/beacon-chain.md` at
`901d0903e7f59fba1243f9ad3bd8e2d490560360`) replaces BLS with XMSS. A validator's record then holds a 32-byte XMSS
key and a new `vrf_root` as its second field, so it has nine fields and the withdrawal credentials move to the third.
At the fork every validator takes a new key: its registered XMSS key, or a hash of its BLS key. Deposits are no longer
signed. Proofs built the old way stop verifying, and stored BLS keys stop matching the chain, so whatever the
contract gates on them (a withdrawal credited, a bond released, a top-up or a guarantee) stops on the fork day with
nobody acting, until the contract is updated. The execution-layer request formats stay the same (48-byte key and
96-byte signature fields), so a contract that only passes them through is not this pattern. Different from PQ-6: the
contract trusts no BLS committee of its own, and nothing becomes forgeable; it checks data about Ethereum's own
validators. Different from the EIP-8151 patterns: nothing here involves `ecrecover`. A beacon-state index that
another fork moves (Gloas makes the state a progressive container) is that fork's change: the card names the
validator format, which only EIP-8530 changes.

**Detection:** contracts that call the beacon roots contract `0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02`, from
traces; confirmed in verified source by a validator merkleised as eight leaves or a validator tree height of 3, a
field index for the withdrawal credentials (1) or the withdrawable epoch (7), `sha256(pubkey ++ bytes16(0))` over a
48-byte key, a comparison with a stored 48-byte signing key, or a BLS12-381 pairing on a deposit signature.

## PQ-26: Only an account without code may withdraw

**Category:** migration-notice

**In words:** Only an account without code can withdraw here; once the account has real code, what it left in the contract stays locked.

A contract keeps a user's own funds or rights (winnings, dividends, a deposit, a vault) and pays them out only to a
caller that has no code: it checks `extcodesize(msg.sender) == 0`, `msg.sender.code.length == 0` or OpenZeppelin's
`isContract`. No signature is involved, so the scheme the account signs with does not matter: the check reads the
caller's code. An account that moves to post-quantum authorisation gets code. An EIP-7702 delegation already reads as
23 bytes of code, and one that EIP-7851 (`SETSELFDELEGATE`) closes to the account's ECDSA key can no longer be cleared
with that key. From then on the check refuses the account for good, and what the contract keeps for it is out of reach
unless an administrator can pay it out. The holder avoids it by withdrawing before migrating; a holder that only
delegated with EIP-7702 can still clear the delegation with its key and withdraw. A card's `impact` is `funds-locked`
when the contract keeps value for the account.

What tells it apart: PQ-16 and PQ-21 rest on the account's own ECDSA signature, which stops counting only under
EIP-8151; here the gate is the code itself, with or without EIP-8151, and a post-quantum signature does not open it.
PQ-20 is the account's own logic; here the logic is another contract's. A gate on `msg.sender == tx.origin` is not this
pattern: under EIP-8141, `ORIGIN` returns a SENDER frame's caller, `tx.sender`, at every call depth, so a migrated
account that sends frame transactions passes it, directly or through its own code. Such a gate refuses only an account
that acts through a relay, such as an ERC-4337 bundler.

**Detection:** a function that pays out a user's own balance behind a check of the caller's code size, with no other
function that reaches the same balance; found from revert strings such as "sorry humans only" or `CALLER EXTCODESIZE`
in runtime code. Confirmed by calling that function from an address with code, which reverts at the check, and from
an address without code, which does not.

## PQ-27: Signatures checked inside a proof

**Category:** quantum-exposure

**In words:** Trusts a proof that signatures were checked inside it (a chain's validators or a rollup's users); a quantum computer could forge them, and the proof would pass.

**Trigger:** committee-keys

The contract accepts a zero-knowledge proof (an SP1 or RISC Zero program wrapped in Groth16 or PLONK, a circuit)
whose program checks the signatures of a set of signers that attests a fact the contract never sees signed: another
chain's validator set signing its headers (Ed25519 in CometBFT and GRANDPA, secp256k1 in a proof-of-authority chain).
On chain there is only the proof and its public values. A quantum computer derives the validators' private keys from
the public keys their chain publishes and signs a false header; the program accepts the forged signatures as valid,
so an honestly generated proof of the false statement verifies, and the contract records what the header says (a
consensus state, a data root) for whatever trusts it. Unlike PQ-7, replacing the proof system with a post-quantum
one does not help: the proof is true about a forged signature. Unlike PQ-5 and PQ-6, the contract does not verify the
signatures itself, so no change to the contract alone can switch the scheme: the signers (often another chain) must
move to post-quantum keys first, then the program and the program key the contract pins must change. A contract can
have both this and PQ-7. An outside issuer's signature (DKIM, a passport, a JWT) is PQ-10, whether the contract
checks it on chain or inside a proof. A signature whose public key is published nowhere (on chain only as a hash,
and not public elsewhere either) is not exposed this way.

**Detection:** a call to a proof verifier with a program key the contract pins (`verifyProof(programVKey, …)`); the
program's source at the commit behind that key shows a signature check (an `ed25519` verify, an ECDSA recovery, a BLS
check) of keys taken from its input. Confirmed by reading the program's dependencies at the versions its lock file
pins.

## PQ-29: A shared signature-verifier module a pre-quantum key can replace

**Category:** quantum-exposure

**In words:** Many accounts trust one upgradeable verifier module; whoever holds its upgrade key, forgeable by a quantum computer, sets what is valid for all of them.

**Trigger:** operator-key

A contract that checks signatures for many accounts or contracts (a shared signature verifier, a validator module an
account installs) sits behind an upgradeable proxy whose upgrade key, or whose own owner, is a pre-quantum account: an
ECDSA EOA, or a multisig of them. A quantum computer that forges that key replaces the module's code and decides what
validates for every account on it, including an account that has moved its own signer to a post-quantum scheme,
because the module, not the account, holds the final say. Unlike PQ-12, which is a wallet's own owner keys, this is one
key over authentication infrastructure shared across many unrelated accounts, and no account's own migration reaches
it; unlike PQ-4, the key does not authorise a value transfer, it replaces the code that authorises everything. The fix
is to move the module's upgrade key to a scheme a quantum computer cannot forge, or to make the module non-upgradeable
once its scheme set is final.

**Detection:** an upgradeable signature-verifier or validator proxy that many accounts use, whose ProxyAdmin owner, or
whose own `owner()`, is a plain ECDSA account or a multisig of them; the accounts' own migration status does not change
what that key can do.

## PQ-30: Elliptic-curve points added to build identifiers

**Category:** classical-exposure

**In words:** Builds token IDs by adding elliptic-curve points; whoever can take discrete logs can give two different positions one ID.

**Trigger:** discrete-log

The contract hashes each part of an identifier to a point of an elliptic curve and adds the points, so that the
identifier does not depend on the order in which its parts were combined (Gnosis's Conditional Tokens: each outcome
collection is a BN254 point, and a nested collection is the sum, through the `ecAdd` precompile `0x06`). Two different
sets of parts with the same sum share an identifier, and finding them is hard only while discrete logarithms are:
whoever knows the logarithms of the hashed points can choose parts, under conditions it creates itself, whose sums
collide. Where the identifier names a token backed by pooled collateral, one deposit then mints a token that can be
redeemed along two paths, and the second payout comes from everyone else's collateral. No key or signature is
involved, so nobody can rotate one: the fix is a contract whose identifiers are plain hashes, and holders moving to it.
On a pairing curve such as BN254 each logarithm is also cheaper than on Ethereum's own curve without a quantum
computer, through the pairing, though a collision needs many of them. Unlike PQ-7 and PQ-11, nothing is verified:
the curve is used as a hash.

**Detection:** a `STATICCALL` to `0x06` with no call to `0x07` or `0x08`, adding a point derived from a hash to a stored
or passed identifier; Gnosis `CTHelpers.getCollectionId`.

## PQ-31: Discrete logarithms in a pairing-friendly curve's group: setup-free proofs, signatures, key bounties

**Category:** classical-exposure

**In words:** Trusts curve maths on a pairing curve with no secret setup (privacy proofs, signatures, a prize for a key); one discrete logarithm fakes them.

**Trigger:** discrete-log

A check whose security rests only on a discrete logarithm in a group of a pairing-friendly curve (BN254, BLS12-381),
computed with point addition and scalar multiplication and no pairing: on Ethereum `ecAdd` and `ecMul` (0x06, 0x07)
on BN254, or the BLS12-381 G1 and G2 addition and multi-scalar-multiplication precompiles. The pairing moves a
discrete logarithm of these groups into a finite field, where it is classically weaker than Ethereum's own keys
(BN254: about 100 bits). Three shapes:

- Proofs with no trusted setup: Bulletproofs range and inner-product arguments and Sigma protocols (one-out-of-many,
  equality, bit proofs) over Pedersen commitments and ElGamal-encrypted balances, as in Zether-style confidential
  pools. The generators are made by hashing to the curve, so nobody holds a trapdoor; soundness rests on nobody
  knowing a discrete logarithm between them. Whoever computes one opens a commitment to two amounts, so a proof of a
  false balance passes and the pool pays out what was never paid in. The discrete logarithm of an account's public
  key also spends that account and decrypts its balances, past ones included, which no upgrade can hide again.
- Signatures over such a group: Schnorr signatures, ring signatures (LSAG) and key proofs that stand for an
  operator's, a group's or one deposit's key. Recovering that key from its public point forges it.
- A payment for the discrete logarithm of a published point: whoever shows a scalar `k` with `k·G` equal to a stored
  point is paid or takes an asset.

The fix is an upgrade, a new deployment or a migration to checks that do not rest on discrete logarithms in these
groups (hash-based proofs, or keys on secp256k1 until post-quantum ones).

Not PQ-6 or PQ-7: those are checked by a pairing, a BLS signature against its signers' keys and a SNARK against
the trapdoor of its setup ceremony; here no pairing is computed. Not PQ-11 or PQ-36: those are the same signatures
and payments on secp256k1, Ethereum's own curve, whose keys are as strong as the account keys. Not PQ-30: there
curve points name or hash positions, and no proof or signature is checked.

**Detection:** `ecAdd`/`ecMul` calls on BN254, or BLS12-381 G1/G2 addition or multi-scalar multiplication, with no
pairing check (0x08, or BLS12-381's 0x0f), usually beside `modexp` for inverses and square roots. Proofs: generators
from a hash-to-curve loop (`mapInto`) and revert strings such as "Inner product proof failed" or "Sigma protocol".
Signatures: a challenge hashed from a point and a message, then `s·G` compared with `R + e·P`. Payments: a scalar from
calldata multiplied by the generator and compared with a stored point. Confirmed from verified source, or from the
checks in bytecode, that value moves or a right is granted on such a check.

## PQ-32: Hardware attestation chains rooted in pre-quantum vendor keys

**Category:** quantum-exposure

**In words:** Admits an enclave key through a hardware vendor's P-384 certificate chain, which a quantum computer could forge.

**Trigger:** issuer-key

The contract checks an attestation document from a hardware vendor (AWS Nitro Enclaves) against a certificate chain
that ends at the vendor's root key, pinned in the code, with every signature ECDSA on P-384. It then trusts the key
the document names: a TEE signer, a prover, an operator. A quantum computer recovers the root or an intermediate key
from its public certificate and signs a document that names a key of its own, with any measurement the contract
accepts. Only the vendor can issue post-quantum attestation; the contract can change its root only by an upgrade or a
new deployment. Unlike PQ-9, the key is a vendor's root, not a user's passkey; unlike PQ-10, the signature vouches for
a machine, not a person. A vendor chain signed with P-256 (Intel SGX and TDX quotes) is PQ-9, and one signed with RSA
(Intel's EPID attestation reports) is PQ-10.

**Detection:** the P-384 curve constants and SHA-384 in the bytecode, beside CBOR (COSE) parsing; a pinned AWS Nitro
root certificate hash; `CertVerified` events of a certificate cache; a function that registers a key after the
attestation passes.

## PQ-35: A secret revealed on chain is checked through `ecrecover`

**Category:** voided-by-migration

**In words:** Checks a revealed secret key with the signature-recovery precompile; whoever sees the secret first can give its address code, and the check then fails for good.

The contract settles something when a party reveals a secret scalar: a swap secret that releases the other side's
funds, a private key an escrow agent must publish on time. It checks the scalar by computing the address of scalar·G
with `ecrecover` used as curve arithmetic (hash 0, `r` the generator's x coordinate, `s` the scalar times that x
modulo the group order) and comparing it with a committed address. The scalar is the private key of the address that
`ecrecover` has to return. Under EIP-8151 `ecrecover` returns nothing for an address with rejected code, and whoever
holds a key can give its address such code: an ECDSA-disabled delegation under EIP-7851 (one EIP-7702 authorization
and one call). So anyone who learns the secret before the reveal is included (the counterparty, a relayer it was
handed to, a block builder, anyone reading the public mempool, or anyone once a first attempt failed on chain) can put
such a transaction first: the reveal fails, and keeps failing, while the secret is public anyway. What the reveal was
to settle then settles against the party that revealed: in an atomic swap the counterparty keeps its own funds and
takes the other side with the secret; an agent that published on time is treated as having failed.

What tells it apart: under PQ-15 the party that voids the check is the one that signed; here it is whoever saw the
secret, and nobody signed anything. Under PQ-22 and PQ-23 an answer is kept or simulated and relied on elsewhere;
here the check runs once, in the call that reveals, and fails because the secret it checks is also a key. When the
scalar never leaves its holder (a VRF or Schnorr nonce), only that holder can give the address code: PQ-11 covers the
curve arithmetic, and this pattern does not apply.

**Detection:** runtime code that holds the generator's x coordinate (`PUSH32 0x79be667e…16f81798`) and calls `0x01`
with a scalar from calldata; in verified source, `ecrecover(0, 27, gx, mulmod(scalar, gx, n))`. Confirmed by replaying
a real reveal with code at the address of the revealed key (`eip8151_signer_code`): it reverts, and passes with an
EIP-7702 delegation there (`eip8151_signer_delegated`).

## PQ-36: A payment for knowing the key behind a published public key

**Category:** quantum-exposure

**In words:** Pays whoever shows the private key behind a public key it has on chain; a quantum computer could compute that key and collect.

**Trigger:** published-key

The contract stores, or takes in calldata, a secp256k1 public key (the point itself, not only its address) and pays
or slashes when someone proves knowledge of the matching private key: by revealing the scalar (checked by curve
arithmetic, often `ecrecover` used to multiply by the generator) or by a signature from that key over a message that
names who is paid. By design only the key's holder, or someone the holder leaked it to, can do that. A quantum
computer derives the private key from the public point and collects in the holder's place: an escrow released to
whoever reveals the key, or a bounty or penalty paid to whoever proves the key leaked.

Unlike PQ-1 and PQ-4, the key does not authorise its holder's own action: showing it is the act being paid for, and
the payee is whoever shows it. Unlike PQ-11, the curve maths proves knowledge of a key, not randomness or a group
signature. A release that also requires a named sender or that sender's signature (an atomic swap whose claim is
gated to its claimer) is not this pattern; nor is a payment for a key found by search (a vanity-address bounty),
which no discrete logarithm answers, nor one whose public key is only committed by its hash or address until the
reveal.

**Detection:** the secp256k1 generator's x (`79be667e…1798`) beside an `ecrecover` whose `r` is that x, or a public
key argument of 64 or 65 bytes hashed into an address and compared with a recovered signer, on a path that transfers
value to the caller or a named payee.

## PQ-37: Delay proofs over an RSA group a quantum computer can open

**Category:** classical-exposure

**In words:** Trusts a delay proof over an RSA modulus for its randomness; a quantum computer factors the modulus and proves any outcome.

**Trigger:** rsa-modulus

A verifiable delay function (Wesolowski or Pietrzak) proves y = x^(2^T) in the group of integers modulo an RSA
modulus N, usually the RSA-2048 challenge number, and the contract uses y as randomness: to pick a lottery's winning
numbers, a draw's winner or the order in which trades run. Both proofs are sound only while the group's order is
unknown. A quantum computer factors N, which gives the order: it then computes y at once and, worse, proves any y it
likes for any input, so it chooses the outcome and takes whatever the outcome pays. The modulus has no holder to
rotate; the fix is a different source of randomness, which needs the contract or the setting that names the verifier
to change.

What tells it apart: PQ-10 trusts an RSA signature by an issuer, whose key the issuer can replace; here nobody holds a
key and the break is the modulus itself. PQ-7 and PQ-8 rest on a trusted setup of a pairing; PQ-11 on secp256k1
curve arithmetic.

**Detection:** a 256-byte modulus constant (the RSA-2048 challenge number starts `c7970ceedcc3b075`) in runtime
code, next to calls to the modexp precompile; then the contracts that call the verifier or name it in storage.

## PQ-39: Secrets published on chain encrypted to RSA keys

**Category:** classical-exposure

**In words:** Publishes on chain a secret encrypted to RSA keys weaker than Ethereum's own; whoever factors the key recovers the secret and acts as its holder.

**Trigger:** rsa-key

A contract stores or emits a ciphertext encrypted to a recipient's RSA public key, and the plaintext is a secret that
authorises signing or moving value: a validator's key share, a withdrawal secret, an operator's key. RSA keys up to
2048 bits give at most 112 bits of security, which the December 2026 advisories single out: large classical
computing may factor them, and a quantum computer does. One recipient, or a threshold of them, decrypts the
ciphertext and recovers the secret, and whoever holds the secret then acts as its holder. SSV Network is the filed
case: its network contract emits each operator's RSA-2048 public key in `OperatorAdded` and, for every validator,
the encrypted shares in `ValidatorAdded`. A threshold of operators' keys (3 of 4, 5 of 7, 7 of 10, 9 of 13) decrypts
the shares and reconstructs the validator's BLS key, which signs exits, slashable messages and, for a validator with
0x00 withdrawal credentials, a change of the withdrawal address that takes its stake. The ciphertext and the public
keys are on chain for good: an upgrade or a key rotation does not retract them, so only rotating the secret itself
(exiting and re-depositing the validator under a fresh key) or moving the funds removes the exposure.

What tells it apart: PQ-10 trusts RSA signatures an outside issuer makes, verified with `modexp`; here the contract
verifies no signature and the RSA key only encrypts data published on chain, so the break is decryption, not forgery.
PQ-6 trusts a BLS aggregate signature the contract checks; here no BLS signature is checked by the contract and the
recovered BLS key signs for the beacon chain. PQ-7 rests on a trusted setup whose trapdoor lets proofs of false
statements verify; here the recovered secret is real and the signature it makes is honest, so a new verifier does
not help. PQ-35 checks a secret revealed on chain through `ecrecover`; here no secret is revealed and no `ecrecover`
is involved, the ciphertext must be decrypted. PQ-25 breaks on the fork's new validator format; nothing here waits
for a fork, the ciphertext is exposed today to anyone who factors the keys.

**Detection:** a contract that emits or stores, beside recipients' public keys (for example an `OperatorAdded` event
carrying a base64 PEM RSA public key), a ciphertext of a fixed public-key-encryption size per recipient (256 bytes
for RSA-2048); confirmed from the protocol's share-encryption code and event layout that the plaintext is a secret
and that a threshold of recipients reconstructs a signing key.

## PQ-40: ETH paid only by a 2,300-gas transfer that someone else sends

**Category:** migration-notice

**In words:** Pays a user's ETH only by a 2,300-gas transfer someone else sends; once the user's account has code whose receive does not fit the stipend, the payout fails.

A contract keeps a user's ETH (a prize, a dividend, a refund, a balance) and pays it out only with `transfer` or `send`,
a `CALL` that forwards the 2,300-gas stipend. No signature is checked on the path and no code-size check on the caller:
the transfer itself fails once the recipient's account has code whose receive does not fit the stipend. Two cases
lock the ETH (the owner's ruling of 2026-12-19, #3455):

- Someone other than the holder sends the transaction that pushes the transfer and does not lose by its failure: a
  keeper, an operator, a round's end paying players, or a caller paying a stored user. The holder's account is cold
  in that transaction; a proxy wallet reads its implementation slot and delegates to a cold implementation, which
  costs more than 2,300 gas. The sender has no reason to warm the holder, so the transfer fails and the ETH stays in
  the contract, or is swept to the operator by the same call.
- The recipient's code cannot take the stipend even when warm: it writes storage, forwards value, or reverts on
  receive. The transfer fails even if the holder's own code ran first.

A holder's own withdrawal with `transfer` is not this pattern: the holder's own transaction runs its code first (a
smart account's execute, an EIP-8141 frame's verification frame, or an access list warms the account and its
implementation), and a wallet that only forwards to its implementation then takes the stipend. What remains is a push
someone else sends, or receive code that cannot take the stipend warm.

A push that already fails with nobody migrating is not this pattern: an oracle or keeper that no longer sends it, or a
recipient whose code already refuses it (rule 1 of "Choosing between patterns").

The holder loses the ETH once its account takes real code (a delegation that EIP-7851 closes to its ECDSA key, or a
smart account with code), unless it withdraws first or moves to code whose receive fits the stipend. An EIP-7702
delegation is code too: resolving it costs the caller nothing, so a cheap receive fits even cold; a delegate whose
receive writes storage or forwards value fails warm. A harness that executed 55 wallet and delegate receive paths at
block 26,660,000 found 49 take the stipend once warm, 7 fail cold but pass warm (Safe 1.3.0/1.4.1, Coinbase Smart
Wallet, AmbireAccount proxy, EIP7702Proxy ×2, SemiModularAccountBytecode), and 5 fail even warm: Kernel V2 proxies,
EIP7702AccountLogicV2 and CTOCDelegate 0xf67b710f revert on any value, and the delegates behind 0x9da26fc2
(0x8a67b502) and 0xb57dda84 (0x3ae1f70c) need about 6.9-7.2k gas warm
([#3740](https://github.com/ethereum/pq-chain-analysis/issues/3740#issuecomment-7871811465)).

What tells it apart: PQ-26 gates on the caller's code size (`extcodesize(msg.sender) == 0`) and refuses a coded
account outright; here no code-size check is involved, a coded account passes the caller check, and the 2,300-gas
transfer to it fails. PQ-16, PQ-19 and PQ-21 rest on the user's ECDSA signature; here no signature is checked on the
path. PQ-20 is the account's own logic; here the paying logic is another contract's. PQ-14 fixes the gas of a call to
`ecrecover`; here the stipend is the gas of the ETH transfer itself. A 2,300-gas payout to a recipient the signers
name in what they sign is not this: they can name an account that takes the stipend.

**Detection:** a `CALL` with the 2,300 stipend (`PUSH2 0x08fc`, `transfer`/`send`) to the caller or a stored user as
the only way a balance leaves, in code that holds ETH, where the function can be called by someone other than the
recipient (a keeper, an operator, a round's end) or the recipient's receive code cannot take the stipend even warm;
confirmed by a call from a third party (or a call with code at the recipient) that fails where the recipient without
code succeeds.

## PQ-41: An operator's fee transfer that every user withdrawal must pass

**Category:** migration-notice

**In words:** Sends the operator's fee by a 2,300-gas transfer inside each user's withdrawal; once the operator's account has code that refuses it, users cannot withdraw.

A user sells, burns or withdraws in its own transaction, and the same call sends a fee to the operator's wallet with
`transfer` (or with a `send` whose failure reverts), which forwards the 2,300-gas stipend. If the operator moves that
wallet to real code whose receive does not fit the stipend, the transfer fails, and with it every user's withdrawal.
The users did nothing, and their own accounts can be plain. The operator's account is cold in a user's transaction, so
a proxy wallet that reads its implementation from storage is enough (PQ-40 gives the measured receive costs). A user
who warms that wallet with an access list gets through when its receive then fits; code that refuses the transfer even
warm shuts everyone out.

The operator acts first: it names another wallet where the contract has a setter, or keeps the wallet plain, or moves
it only to code whose receive fits the stipend cold. Where no setter exists, only the operator's own account can undo
the block. The card names the wallet, the setter and who can call it, or says there is none.

What tells it apart: under PQ-40 the payee loses its own ETH when its own account takes code; here the payee of a
small fee takes code and other people's ETH is stuck. Under PQ-14 the call fails for everyone the day the change
activates; here it fails only once the operator migrates. No signature is checked on the path, unlike PQ-16, PQ-17,
PQ-19 and PQ-21. Not this pattern: a fee sent with an unchecked `send` or `call` (the withdrawal goes through without
it), a fee the operator collects in a call of its own, a wallet that is already a contract, and a withdrawal with
another path that pays no fee.

**Detection:** a `transfer`, or a `send` inside `require`, to a stored or fixed operator address, on the only path by
which users take ETH out. Confirmed by a real user withdrawal replayed on the state before it: it succeeds, and it
reverts with code at the operator's address that needs more than 2,300 gas.

## PQ-42: A payment to the previous holder that the next holder's call must make

**Category:** migration-notice

**In words:** Pays the old holder by a 2,300-gas transfer inside the next holder's call; once the old holder's account has code that refuses it, nobody can take over.

A contract records who holds a position (the registrant of an NFT, the owner of a card, a captain's seat). When
someone takes the position over, the same call pays the previous holder with `transfer`, which forwards the 2,300-gas
stipend and reverts when it fails. If the previous holder's account has taken real code whose receive does not fit the
stipend, the takeover reverts, and so does everyone else's: the position stays with that holder. The call usually
brings its own payment, which returns to the caller, so no ETH is lost; what is lost is the next holder's use of the
contract. An access list that warms the previous holder's account gets through when its receive then fits; code that
refuses the transfer even warm blocks the position until that account changes.

The holder acts first, by giving the position up before it migrates, where the contract allows it, or by moving only
to code whose receive fits the stipend cold. The contract's team can fix it only by crediting the previous holder and
letting it withdraw, which needs an upgrade or a new deployment.

What tells it apart: under PQ-40 the payee's own ETH stays in the contract; here nothing the contract holds is locked,
and the one shut out is a third party. When the call that fails is a payout of ETH the contract owes the previous
holder and no other call pays it, that is PQ-40. No signature is checked on the path, unlike PQ-16, PQ-19 and PQ-21.
Not this pattern: a payment sent with an unchecked `send` or credited to a balance, and a position whose round is over
for good.

**Detection:** a `transfer` to a stored holder, followed in the same function by an assignment of that slot to
`msg.sender`. Confirmed by a real takeover replayed on the state before it: it succeeds, and it reverts with code at
the previous holder's address that needs more than 2,300 gas.

## Every pattern

- PQ-1 (quantum-exposure): Accepts a user's signature only in today's scheme (ECDSA), which a quantum computer could forge to act for that user.
- PQ-2 (quantum-exposure): Accepts newer signatures but still also accepts today's (ECDSA) ones, which a quantum computer could forge.
- PQ-3 (quantum-exposure): Passes only short, old-style signatures to smart accounts, so accounts with post-quantum keys cannot use it.
- PQ-4 (quantum-exposure): Trusts one operator's signing key to move value; a quantum computer could forge that key.
- PQ-5 (quantum-exposure): Trusts a group of signers, such as a bridge or oracle committee; forging enough of their keys fakes its messages.
- PQ-6 (classical-exposure): Trusts a committee's combined (BLS) signature, which a quantum computer could forge.
- PQ-7 (classical-exposure): Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.
- PQ-8 (classical-exposure): Relies on blob data commitments (KZG) whose setup a quantum computer could break.
- PQ-9 (classical-exposure): Accepts passkey (P-256) signatures, which a quantum computer could forge.
- PQ-10 (classical-exposure): Trusts RSA signatures from an outside issuer (email, passport, identity), which a quantum computer could forge.
- PQ-11 (quantum-exposure): Uses elliptic-curve maths for randomness or group signatures; a quantum computer could pick the result or sign for the group.
- PQ-12 (quantum-exposure): A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
- PQ-13 (quantum-exposure): Asks smart accounts to check their own signatures first, so an account that moved to post-quantum keys is safe here.
- PQ-14 (breaks-at-activation): Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
- PQ-15 (voided-by-migration): Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
- PQ-16 (migration-notice): Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
- PQ-17 (migration-notice): Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
- PQ-18 (breaks-at-activation): A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
- PQ-19 (migration-notice): A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
- PQ-20 (migration-notice): An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
- PQ-21 (migration-notice): Joining or registering needs the account's own signature; an account with real code can no longer join.
- PQ-22 (voided-by-migration): Answers another chain's signature checks with this chain's precompile; once a signer has real code here, a dispute about that chain can be decided wrongly.
- PQ-23 (voided-by-migration): Re-checks signatures a bundler already simulated; one signer taking real code voids every pending operation that recovers it.
- PQ-24 (quantum-exposure): Checks a user's signature with its own curve maths, not Ethereum's built-in check; a quantum computer could forge it, and no protocol fix reaches it.
- PQ-25 (breaks-at-activation): Checks validators against today's beacon-chain format (BLS keys, eight-field records), which the switch to post-quantum validator keys changes.
- PQ-26 (migration-notice): Only an account without code can withdraw here; once the account has real code, what it left in the contract stays locked.
- PQ-27 (quantum-exposure): Trusts a proof that signatures were checked inside it (a chain's validators or a rollup's users); a quantum computer could forge them, and the proof would pass.
- PQ-29 (quantum-exposure): Many accounts trust one upgradeable verifier module; whoever holds its upgrade key, forgeable by a quantum computer, sets what is valid for all of them.
- PQ-30 (classical-exposure): Builds token IDs by adding elliptic-curve points; whoever can take discrete logs can give two different positions one ID.
- PQ-31 (classical-exposure): Trusts curve maths on a pairing curve with no secret setup (privacy proofs, signatures, a prize for a key); one discrete logarithm fakes them.
- PQ-32 (quantum-exposure): Admits an enclave key through a hardware vendor's P-384 certificate chain, which a quantum computer could forge.
- PQ-35 (voided-by-migration): Checks a revealed secret key with the signature-recovery precompile; whoever sees the secret first can give its address code, and the check then fails for good.
- PQ-36 (quantum-exposure): Pays whoever shows the private key behind a public key it has on chain; a quantum computer could compute that key and collect.
- PQ-37 (classical-exposure): Trusts a delay proof over an RSA modulus for its randomness; a quantum computer factors the modulus and proves any outcome.
- PQ-39 (classical-exposure): Publishes on chain a secret encrypted to RSA keys weaker than Ethereum's own; whoever factors the key recovers the secret and acts as its holder.
- PQ-40 (migration-notice): Pays a user's ETH only by a 2,300-gas transfer someone else sends; once the user's account has code whose receive does not fit the stipend, the payout fails.
- PQ-41 (migration-notice): Sends the operator's fee by a 2,300-gas transfer inside each user's withdrawal; once the operator's account has code that refuses it, users cannot withdraw.
- PQ-42 (migration-notice): Pays the old holder by a 2,300-gas transfer inside the next holder's call; once the old holder's account has code that refuses it, nobody can take over.
