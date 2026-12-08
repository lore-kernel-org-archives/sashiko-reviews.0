Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691133;
	b=rWWMSxm29gYW+W7PWd9m6ZKk0+la+4Q9RCiVZST26HvbMLaT8WI9QNdwyO7IK7cXBhz4
	 lGPNNb4SDYvKctgKj5NdBVqR5oW5jb/kur9/SGz1mngxWaDWIxn5gKVz6jn1+/TfL81G7
	 kLQ/PYXL+xPOoBuegYtS9ziA87KgOIY90Xi4h8wtSRfXS9cNOxwvREU8YGD39uE6EECEC
	 QAM+fMFGt1DP77UBVvYINeoIQQr1WdsnswCzNmHQCDsvg3H0hYeop8DPmdhmDnqOf5rnB
	 psRk2UA5TzWZi/GTHI4XTiG9YSI1wI5VAqFdivhXTHl7w1/OnH+eoFoPDm4kQiHDImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691133;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	b=IePj9d33T1inNzzBbCu8Txca8E5fE5+DQnA8AvwCjJPMZ2gnFubmMiSAde9Gbqmz2wpc
	 sMFsTIXu5/R4ZKbluXN7iGTWIwF1HAz6LBCM84fEfLQYMRzwtsYP2CwxBbTJErONIda4B
	 Ocl12ERbgLwX8S1O5Vtz2SA5E086WyWhKPJdEXgnBnUaVObdcytEKh80b3ZekpoOd4KRr
	 2LIJHVAGXNr0W4JXUn0aCcvpAJM+FCB8mAotvQm8PHWDq/2f+6fwwIVVnizkegbmnOJKH
	 A8wofZ/NucyBd6lZpKTZBMAsEyC4TwMHi5yOxvrs76t7iMugDrEzdXFriWmAynBH9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMmO8Zus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E8A606A336
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMmO8Zus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA401F0092B
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691132;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EMmO8ZusF4VNn3sivKO9qjV7PsnKu2Q5HB6dieXyjUpIVxdqjQFGD1ozce1fCZHAC
	 trjViC37wlAtXcfe4B1Cmzs7S3yVqxp5NUb49IqnydSSKPqK8T1929eGEtw34K0rKW
	 8zb60o4xBWU6lb3/8kSYkw8kMBDnYzAZ6hX4Fwtkqx+iR+Odj5lZxvs/tfjOkkhkAT
	 oT3sm189PDvx8cwL3IGvFzYUezNcX0U0aTa2WDhvFCZI6QDdRAkwRXcKIcO2fx06ls
	 QEo60vd+puqop11Say0kZtd9FWl5/CbAihcqp3rSXmH5J0coRSThkgoO49+4ZL2jCs
	 vqOr3t8GHCXtw==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a08e4f95eso330517885a.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 16:52:12 -0800 (PST)
X-Gm-Message-State: APuU4Z+PycJTs24OXHTFhszRKapZV+Y9gHxLb4v0rsxvnZ/d5oXWwXL+
	ir2QlH5k+8I5AkgZ7kjsu121Zn43wnY0LkHlQLhCiuM/OEYSwBSk/X0FrI+GqibsCq7NysCxkDy
	J0N1Xhh6afJhpI0if25dI5jcLn6PWTJ4=
X-Received: by 2002:a05:622a:40e:b0:536:9140:e2be with SMTP id
 d75a77b69052e-55e38d9e291mr169385351cf.74.1796691131973; Mon, 07 Dec 2026
 16:52:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com> <sashiko-outbox-251025@kernel.org>
 <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
In-Reply-To: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 08:52:00 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
X-Gm-Features: Aa3M54qgZiCw8-Thyw3QCz6klgv6h7QXj9YAGlknRtzhWOcqu2bCo6TSCkRkccA
Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, linux-mm@kvack.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:40=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> > [Severity: High]
> > Can vma_start_read() still run synchronous mmdrop() while the caller's
> > RCU read lock is held?
>
> Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()"), which this series depends on, as the cover letter
> says. That commit is in mm-hotfixes-unstable, but not yet in the tree
> tested here.

The patch is now in Linus' tree as of Linux 7.5-rc6:

https://lwn.net/Articles/1111668/
