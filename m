Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337737;
	b=b+q/OIk1gopiFum3RyFL2pnAAEVtXko+C8UzjZYCTLyIS6oQqc2NhhgAQlL71OmFBvcR
	 NbmTDsDMbnM8pMIo/3oFyU23P6umecjkO7ncpdnnqertYkJsKbXiQiFtc60AxS4VhQa5Q
	 SRTwop3L4fAqlFrXMGmspB+XZSJ76kReb+HKzmUbsivaBR7YNoi+2EXHP34fGG2QP/Jpb
	 aTBZuM3q1HQth36jL9vST2H7ea563lXeGMrD1ESCntIJQHdo9qahtX1vvk1O2uwfrmRZS
	 /iJDzSlGd3qu1RM1ZzjGD38io7k4lq/G1DHhooxEGSkpMdyKak3Dl26OPzuKLJ0152w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
	b=hg1wsXm/JUEneybk4bFt27eHLpzN0ZoZvacE0aU+61ndvB3Xp19zH11E/8fNw7B4XI7B
	 tScp/w3FtpHKdr/vYS+tKqw1lkJd/2B6osVJcC0F2WiE6zdPC9C/k89VD/LFrwA0tiNIU
	 sXjPXjCwYCuKQ496uXz3SJvX/19gwFqOl4XCy2/dH7u76oMXroTKq+VwrwzfLhflVpNbW
	 ff1im//y7heK8o/wSeflgfl2fKm1shxwQDo2QZGFkD9IkLrEmXxw+4g4lcV+oXul17FMk
	 EPMfo/R/UsjlBiOgoOmq+IJvL3gsRAIVA5vWxZzEKrqTvK6Rh3QFcQc4oaO8uBbAylA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gbj+rX7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A77606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gbj+rX7y
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so1559950c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:28:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797337737; cv=none;
        d=google.com; s=arc-20260327;
        b=mZMX1XkPD2pakSvLfcw9ewIFOMhgLbbg+VP/w6yLapOMZCSJ8dPZQxRdSee7VGPo9N
         wEVzsBSNlYFbl7gARCNRbZuxp8+A1IbUC9HS4OtpyBCrv3dsF16yO6pA7OCjyQKOwET9
         kNz5GH8IyehJ9SRAYJbnhpVhKn2bbbO/lUaDqfQq1kKi9idVgo2bQbeE79H/AMpe/ET+
         hI9QUdCnKtnBosOSk3H9roelyAzofJOAu87cfok80RAxRaFGKTing1z5Dj0iLcK3VnV1
         i74t7tA9MGRFum+sOsJoAaZ647h+X5NR5DPc9jS7Or9xWexDy8bB0NYwo7JWYTp9g2Ru
         +jDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        fh=w4SvJx5gR2+MS4vL6fkJpMIzkD6CYceGGeTDGoM+xP0=;
        b=SQp+ovk11W1coy8YLQicVKZjDsMNcsPNoyZRlyAQR2PgbDh+sxVY9XbXLyC1DDc239
         9WWNpCCLUWDjjDVAHMdVzUKtR90TQYKHKAhIRdJJO3yv0xuuWLuaoexxZSe/ApvAZu5H
         wfhhli58FcfU9g35NifyJ2mWK/wUf8Zj9OTXCVJzlCEDHOTlxEqTyL6s0Yt7ueQeIcrS
         qMTCkmmJvZziOxbTpKE9CaYetNPzNUqZPecJUtruNDK1nkUebYYrNFHXg8+Bs/gVe6MF
         IRigQBUX3Ic/6hA+IunTyahjLUxygIfXdB+p9ENEkCQCF5eP9pKMWqkElKOnAj7zSa7j
         +jFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797337737; x=1797942537; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        b=Gbj+rX7yXGaxnOiPza/waIpb+Wzp5nduWHKtY5YV2JnuRO7RW8rk4I5DvakSD0DSXj
         XyILhZXw51tem6IjqxhkESx4YTqqx7hKb5WPSjUQoW3xeNYFsnbfptoHuhG5nQFqyL4G
         5E2bzMYoWFAZaF1GH4JHy3jspFwiVnv2FS/OJAAMCtEYWT1KpLtXlGDcVI6vXmZgDwaa
         ZxwrXD9Spz5dXKuhK0/9cAVEHtC0UMQSoCtQZoVOE0sLLQiwpuyrLYSp87+b8uI25bLe
         rlJY1mrHYEqSebaklUsfxZNExT+3UcxzBs8fkDtqF9jg3T8AAX17Gj+baidtbxWA4+fj
         cDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337737; x=1797942537;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        b=hx+WTf3XjzsM2JtnVuzcpQgAEmt86DHpxALIurY6VY/tGQn9wq8ocXVBLhVNU/Hm9w
         NANvwepjv2UFuL5puAy/CzsN1uZWv7f+G5LyLIrNnY9OKHMWOkW3r/WvxUpj3Zq2LV0K
         VgjCR9VZqpyODgf8qm/uUoNhUJ4VyzOTdDZ7sKO1U0KqVAVYt2YwnNMMRbnnPWvBpMDp
         a+ISvatdpns6aPSea2W6cQ3luUQYXOSysV31h9cLFZs2h9HYo9YG2JlOgZMVoD26wsiR
         TkEKhR1YkCF4SufO2D3JR5O1H/bppxwExd+TyQQ3Ox1h6U644chy+a7duZAEXh7tVNDw
         HwdQ==
X-Gm-Message-State: AB4q+uEE1y54FrcySKL9qU79flDNSRHsdr/JdsD0muf06KBjc7N0J4VN
	9gfzD/2qCiushzICFm5bR4+9vdLj9UItBgZNZG9GkD5sklBeL9HK9c9w/o8OOLZd0oUpz9zISsh
	BWOd+NimBzJAiQlCcUaROPsykaaOG7yJY+mRcHuek
X-Gm-Gg: AZFdTZeYo6iQFimuo/AUtObMeSqxLBUn8usKU2oZ8A4Vwwstsp5e18+NIMmxgHxUx8e
	FqhobUknmrhy6PZVSZ2oBvgVoXfjhJt1yfJKsRUNPDvPBwr2NvDQcqZrFlrtvFt9gbpJrh7+a6v
	ScDZFRwhoHXbLPdPoL58QZ0m7cmrqxbWpdHCeFo4i8wItot3Pb9KqgHuZPkuQA/Gk7f/i3IZC3b
	ev7vE5IgtbVZmA5rY7/4y7rxLvwE1fO+qx1Nd7d9ngoVKRPh2pvFVUJXWudu4bFiv55crA7F7f0
	XdSX+MHZiDWjFZL2kc6LqNDpdIx2eyQzXNTzGFcerQPOsYalEvdaHxss/fLAnvvnTrs6ZpK5nXt
	ATPXZ1Lny64OYjJO457rUxn/mBwKSm0M3a4iaoAoGX4nl2h196+ViH60f2g==
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id
 a92af1059eb24-1b6252bbab5mr8389694c88.22.1797337735873; Tue, 15 Dec 2026
 04:28:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215091156.2373660-1-fuad.tabba@linux.dev>
 <sashiko-outbox-270294@kernel.org> <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
In-Reply-To: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
From: Quentin Perret <qperret@google.com>
Date: Tue, 15 Dec 2026 13:28:43 +0100
X-Gm-Features: Aa3M54qWeHKjNnGztPXNk6KdLlI7ZUE04xddxxU4IkhmLPEsIIBsADfFzEGy-ew
Message-ID: <CAPwzONnJ6PiChq-mSSEhJaF6XuEovSsZbeTcXjgaSkSAQ8+nAw@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin
 returns -ENOMEM
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, kvmarm@lists.linux.dev, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Fuad,

On Tue, Dec 15, 2026 at 10:45=E2=80=AFAM Fuad Tabba <fuad.tabba@linux.dev> =
wrote:
>
> On Tue, 15 Dec 2026 09:20:58 +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] KVM: arm64: infinite retry livelock on -ENOMEM in
> >   protected_pkvm_mem_abort()
>
> Intended, as discussed in v1 [1]. The vCPU thread can still be killed.

The original discussion was about the VMM giving pinned memory to a
pVM, but I think Sashiko's comment here is a bit different.

Running out of memory budget under memcg, or running out of
non-moveable pages in the system isn't something we can blame on the
VMM. We really shouldn't livelock the vCPUs in this situation, IMO.
So, unless there is a better way to differentiate the reasons why we
got -ENOMEM back from pin_user_pages(), we can't just outright repaint
it to 0...
