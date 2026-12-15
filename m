Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377972;
	b=APgxEwjEAAHoeiDRfbbXrPhsZSwSzrGFkBq/8Mliq9634B6sDLBZHOIMoikvqWC4GZdL
	 xUF5KZNHoc1oQa9QUUN1pFm9lc4/wjTpBBbqj3sZ963ppz/tTGBGqS+lE5+hI4JgYhhPH
	 1ihsCUhqVQFXXdiVnlbFGWpfi/Yze6xW8tC9813L+RF7DOWkVRoPv1eE/n/HSslSvOCyp
	 bm4iuFChHN+ddjwKQbkUDvHUs/u13eNoEJ/3+9CbCrNkAlgbs1LMRUx16zjqZA93NqY6T
	 k2NtNZiUODleUkdAPcTmTn7DwIntYHkWd7XJEv49H6SwGCXqdiJn5UTE5OayKMcIeQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377972;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:
	 X-GND-Score:X-GND-Cause;
	bh=syfW5EpBQ+BjrjqJMjxv1oyYd8YA6SXTmYXN+4r5rrw=;
	b=fqkDSfxMoc3QklHHlA/2RrSUSXAY9tZwgjk/JuAetsQTU/4r9SNefMKZeZZrTGGro6/9
	 /SBEOY6S/ANv7vl29joYP5PjZUXI2DZz7FewqDgUqD1oTIUkiQsZDFQZqCgt12UY7p5eK
	 8iFdwVj+dfrivVFFU7e0empJ+FGYM+bjnleTfFbZ6h8XqDpkLXaPhcaSy2HX+x0ZUVgFC
	 qUDCMh5ump+KkBpAf5W+zNRJVyJpm598LjyDOP8/IIJqhDTynYJ7Oml7uXOTQzJZPOrIl
	 JAx/IuC4DAxJAGfVj5uGxduoEJvZv1QpAPNzaRZdW4hue6m/zaDpxGT6GtTfNuCAOWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=gNEPV+GS;
	arc=none smtp.remote-ip=217.70.183.197
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net [217.70.183.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A33606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 23:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=gNEPV+GS
Received: by mail.gandi.net (Postfix) with ESMTPSA id 335C23E80E;
	Tue, 15 Dec 2026 23:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797377964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=syfW5EpBQ+BjrjqJMjxv1oyYd8YA6SXTmYXN+4r5rrw=;
	b=gNEPV+GSCZ5MqstcW6kcBftwOkoiCfkAS0Jg9E/0z00N8c/UQLjIaXvy/CuJr562VxesXu
	JpsaePOJtzhQJrE7WOmgwsZpsupLmmWSNTuY2TdeD3Vvr8rhkb9NMHpoXgwaPK/85tw6HI
	0rQsQolV1T1X9nCthZ39UWLYF8vGV7D7JJTGIe9kgsc4tRjwIu5MfMqb/ilA9ir6SyWh7W
	sDZZbE6rkQfMzcM/LTfxacoUQPjEHe5m/98jl5bYY3njZ/I/uuW89JLJ5kDdYKxTTWwxg8
	3uKOZtktAjiz7U8r0RC4L91HB03XXtYXsuAnwCNoicfBsPKOqNPVWXr0aaITnA==
Date: Wed, 16 Dec 2026 00:39:23 +0100
From: Patrick Boettcher <p@yai.se>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <20261216003923.18d06751@yaise-pc1>
In-Reply-To: <sashiko-outbox-271589@kernel.org>
References: <20261215231734.1290225-1-p@yai.se>
	<sashiko-outbox-271589@kernel.org>
Organization: YAISE SASU
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-GND-Sasl: p@yai.se
X-GND-State: clean
X-GND-Score: 0
X-GND-Cause: dmFkZTFBCG35krhgtFF7WwX7UmWa8mgab1it4mGgFXvfXp4O/dVuU3QVKbaDNPVUhJL5lH2stbFR16T0UraF/R97GWDIXY68f3wev99ekiXHfPYxMmc+Nsac4i/hyaSeGCr5TYu7cSrMpzqE2cUSumiQM3qqEummDXsNQw0vOWW3fKso/XJcubDJGv1DE2lBTyL/vQ7hwaIE1uOd1/3zWEbkusmH6nql7edU7vcf6DQP4YmMnuQoYLnTn591sUIWEuI7l/L1vnhF/eTKnp+Lqo4IPFx7dVhkpVwMAuesL0z6CkZRvnNxCV/ueG4rF/mikokIUzEMPFbPvKFQJJEB56snSLTyVxBlNHeHv+UFajQWAoGJClPi7dXBhLClIyW6xpnIHzqgqbYV/oBsvJSBinIE1Svyy/PU9wZUn+rQKi0bMWoUCvWBywxuTuWKl4nhTwQ+W7xFYkIw6LvtPm1N8uxbnbC2LS1Huc+WPVFEo3z/jGkU13+7gRlGjkXie/htm0SStkogoJN4HMwSoPZC1ElqTZn3/DkCLN9ci1QK7q/FI5w2aXfj/+ryGEZgBSdl43j0I7P4bJROekJm5VfOP5zzaodZ6gDjaAVRXdganVKu2eLsSVGiWM2/Yg59BCbsv/Q3hS7Ix41jYIwDOceBYZ9pEmlg3ZTuBlAIk3KXLsX/a6drwA

On Tue, 15 Dec 2026 23:31:33 +0000
sashiko-bot@kernel.org wrote:
>> Fixes: f273387b0485 ("xfs: refactor reflink functions to use
>> xfs_trans_alloc_inode") Cc: stable@vger.kernel.org
>> Signed-off-by: J=C3=A9r=C3=B4me Bertorelle <jerome.bertorelle@vsora.com>
>> Signed-off-by: Patrick Boettcher <p@yai.se> =20
>
>[Severity: Low]
>Should the Fixes tag cite 3a1af6c317d0 ("xfs: refactor common
>transaction/inode/quota allocation idiom") instead?
>
>Commit f273387b0485 ("xfs: refactor reflink functions to use
>xfs_trans_alloc_inode") only converted reflink callers and did not
>modify fs/xfs/xfs_trans.c.  The join-before-dqattach ordering in
>xfs_trans_alloc_inode() was introduced when that helper was added:
>
>  Fixes: 3a1af6c317d0 ("xfs: refactor common transaction/inode/quota
> allocation idiom")


The ordering in xfs_trans_alloc_inode() does come from 3a1af6c317d0,
but at that commit every caller attached the dquots before calling it:
xfs_attr_set(), xfs_iomap_write_unwritten() and xfs_free_file_space()
(for xfs_unmap_extent()) all call xfs_qm_dqattach() first.  The
xfs_qm_dqattach_locked() in the helper therefore found the dquots
attached and never dropped the ILOCK.

The first caller that relied on the helper to attach them was
xfs_reflink_allocate_cow(), converted by f273387b0485; before that it
attached the dquots before joining the inode.  That is the path we hit.

Both commits are in v5.12, so the stable range is the same. =20

Carlos, I can add a second Fixes: line for 3a1af6c317d0 if you prefer.

--
Patrick.
