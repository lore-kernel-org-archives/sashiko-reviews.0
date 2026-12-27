Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369486;
	b=tvikqOibYK8B8ghUh7K2KF0go6GThilnJmI+oB0EEB1iJqCtzkYuphQoR3VUi5cGtjNR
	 MQVW1UdkrwGrNhwYiE/Ypjl5ej+BMzODUfk0IAGzk1m3Ix//W6pWJteD29f88+qln2G2Y
	 DFr0GAUUkEhVFD6oNK+KRz3SstGz/7BGxcRwlHxMQlP9jMesBQ8fFW7G2O3QSq5bD+sow
	 kDQYlNOaKtASwSE23+YL69KZiAev5UA1rUzWaYgkIFrlNjIA1DVGbI8QFLIag/PRiCgoq
	 x+s3KB56oOtP+/EV7AGJlolMmFOFWx9bjso/3Fclz2kIVCuc1nJ13BSpBGGTGkRRmTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
	b=X6tf+wPiVKxFQhm4cuiE9ZiAnEHWOW+XVSmTLn8lOUxMHNPArFAPpglLgB1+TuNroLB2
	 qbeeNb1Bo5wkOLzn4dYxbr/5MDOqelvq40bKaxBzAF+Ptj1XuDZ2Wpx/swM1b+iBpFzU4
	 X2VWZtsVm32I609FTUrFK/SorBoZsBRMtw5Yh3kE0SLYoZbobekDlNFt60QChHAGM/Rx3
	 7nqQywzSBmPBc8bwSdFZyla9mYGFajRsOeHgiq6UJPf5vFYYHTxhGABC0CXz2RsxCLXYS
	 VvYOtbwNHL92qI+jc0z0lIJb3c0OtGpvTrEuUDQyK8mt+FFdDjmpiH7qTvdn2EM2NKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFzQKJwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2682E606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2682E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFzQKJwP
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so652932966b.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:04:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798369484; cv=none;
        d=google.com; s=arc-20260327;
        b=WhDr0N1o4GlY7IFKYAhAfUcKL/0PWrBNt9ZoSuxWuKgK5VM7IaBgqpz/f8322ZoRNx
         OWWUZuWqtD9sPnoego9friV77H9c3gbO2jU1n9rgCV1sOxdP+qpSM3amehLZJlPnWl39
         W7NXmQ7DaMfrwTBq13iu6LCiJuCIZqPfJ0lxCLCHk81Lr0zdWoMnUNIUYLk56zRu1SGZ
         12FfHHT0tXnGkXZnGANQ6HYe4ShfICh63W9SGFvO1RXa/cwvJR+X2x7yGv8/h24guAJD
         tJeczk8EXCy87tev4izALQ37i/kp+MKqxAt/y7vItdictqyNt7rTtQ90Ims+3BPdaJNx
         0uAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        fh=c+6PqL0eFhkMMa8CzMzzJSrZ0cGg5naDRRzl5WPGJ40=;
        b=V6t5HVpuNWRd2wg98FBwYSE8u2HIHQku428BbmTueLmN9FKOvR6M/YHmUbUMM+5H7F
         0ru+zJcGzwiok+DFYzIwZKFvbAxN28sZOLfggfZKArY27yDlUny8R+6+b3KyZQnGUSgX
         wgUYgPhO7uUkHuV2nioJ8BDotLWxXx15wfkC5BgrNRupFzj0ls9+nBg+Bhmg44nrzYt+
         /OmYKpMz0tvBVoxNeTKB5qH7WL0wRw/SIIbeOQ6FX7FuZmBXf0+VeT4ihSAkU7zhCuKs
         LZhLXO7dC+DsAeURrnYPZAdL3PDPMUFzb5t/++SS/nwvlyFjrNb5Y4k30HT3eU6q2iRE
         nbSg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369484; x=1798974284; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        b=nFzQKJwPJpGXFnVT3w709wDB66Thh5VD7qoPNcnGuceY5k+XzuTPMI5hmZVTdSurd/
         +hGjevZG72Zr9bWELh0dvtXuvLfcBG9vTdNvcZ0lO0ac9OljO92krK/kQqoQRzoF6KFm
         lCqsoeTpmodXMQsjfTBDFLuvClDfKiYJQjTCcMJHIwypAC86o7UX5GqxscXigyYYVO8/
         LZH/SEVaMnC4Q1mNYv5Vhhhvaixzk7lYMGqbma1plmu+QZ479AkjuzEd7cAhGTipu5eK
         jHdgsWfZx1W5RNojF/w2ivIw5iSbKACQctXN3xisCDBKBpl17VNUbh/tw27xafa0NQHr
         InGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369484; x=1798974284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        b=0Rr6+6YZ7e9ZviynFJcL9pBCrFhLecHGsCrrJn1mSrgjVc/0E5s2EteyoVjRw45zsr
         JugtgMCuNK9t307juKMFKNKGtj0g91Ij2SgMVvJpaLhmYKqhmGnE54U4I0wZ6y6u70YY
         QqIpBgo1r8Be8fDne2yYJaxxbg/m8PiT6xKfBx8reJat9eyGC4V0OPVr5V0N8dYPS4a4
         B0RopXK0NL77WQkpx589jOkhtBK37/Q0aXSL0VrXssdWEBPWfNOB7LTluvrMNM42taXH
         9rDeoOQSGnK3kduiP3NEn8Y8qTx3eCGJyD4Exzl5nxVDpiPYO6SULadM4y7A0yL7BvqC
         S+yQ==
X-Gm-Message-State: AB4q+uFTH+j//MDGolVKUMeG8jR6H7u3XmLdetVIT5CyKreyGzHY/yfJ
	AUhFyeGhA2rJqZDcHwjqBjIcplK4RrcIuZHJfBnZpSt/MnrsKRRslSEGzOjcCw0bXBkDj3ysUa3
	FLTrV8cGG7jEpRqyNOJlE1wPof1AYelQ=
X-Gm-Gg: AZFdTZes19wCs0bUf7YUtPaYL6pV6pECvG8trZscGtnZyyk2eaSdbmQga8ZRNgKn2co
	c5TeO9cjtmpVGFH9Hss2z0MXsqM46EN1oH0MN4Exw1iLpo7zf9UQ9GBtxwb1yrd2mrhiAAVoeoN
	Hf4V9TtQtGYmxDNvf/N+68IoaEQ4BWzNmqNuhhDHAP9HEc/CLXldGrJAU+TxBmHMyPu8j+iGWxR
	rax1rh+iEaiGUOr52/4qtuYo2qD2YaA+U6zrun3QfA/d2vfcrNzYHFfwjDCjsBGiwPPtVsr0RIN
	lZyk6+CXbdRJq/4RDFhhwxq82uRnxs4hJ4qgyscQ8j22IChnKPpNARUUSKGLWWgW6+1SdE+C9Ld
	FccBfQrUqe2ZNlPD6a9szigc4cO4eUOukMDvAq3gxnUob+SH6+dZmEooozKxkZVRqN2ELYjGh1Z
	iBr4ZAnsRwz84HUTLr0YJVZjXuaspex0dtZNNIaBjC+w==
X-Received: by 2002:a17:907:d25:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c59ea94962amr1051902266b.44.1798369484239; Sun, 27 Dec 2026
 03:04:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com>
 <sashiko-outbox-288497@kernel.org> <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
 <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
In-Reply-To: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 13:04:31 +0200
X-Gm-Features: Aa3M54ojaTslfTdjASQ55N0HwflC5mx5GP82LVPHRy8MxHfU2nMYdzUx_DxCiSc
Message-ID: <CAO+rqLjepg3in-EOPmzT0m-u2Z0E9Lumt=uvRZ4h53OEygxyVQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

You are right, thanks. I tested this case, and a member of the group really
loses read and write with v4.

v5 also counts an ACL_GROUP entry for the group of the file, limited by the
mask. In your example, the group now keeps rw-. If the SD changes the group=
,
the entry for the new group counts. Patch 2/2 uses the same bits for a deny
ACE on the group, so that is fixed too.

I will send v5 now. It also has the fixes from my last mail.

Best,
Michalis

On Sun, Dec 27, 2026 at 5:30=E2=80=AFAM Namjae Jeon <linkinjeon@kernel.org>=
 wrote:
>
> On Sat, Dec 26, 2026 at 8:24=E2=80=AFAM Michail Andreas Michalopoulos
> <mike.michalo@gmail.com> wrote:
> >
> > Hi Namjae!
> >
> > I checked the Sashiko comments on v4 against the old code, on tmpfs.
> >
> > - An allow ACE followed by a deny ACE for the same user: this is real. =
On a
> >   0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. =
The
> >   old code does the same. I will fix it in v5.
> >
> > - The owner and group bits of i_mode, and the ACL mask, are not updated=
 from
> >   the DACL: also real, but the old code does the same. On a 0606 file,
> >   "deny bob: Write" has no effect, because the mask stays empty. The pa=
tch
> >   does not grant anything new here. Changing this also changes what all=
ow
> >   ACEs do, so I would prefer a separate patch.
> >
> > - set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v=
4.
> >   From reading the code, SELinux and Smack make the same check in
> >   notify_change(), which now runs just before it. nfsd also calls
> >   set_posix_acl() directly. I can add a line about it to the commit mes=
sage.
> >
> > - A chmod at the same time as the SD is set can be overwritten. The win=
dow
> >   is small and the old code has it too.
> >
> > There are also two regressions in v4. Please do not apply v4:
> >
> > - Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a =
POSIX
> >   ACL and an NFS client holds a delegation. The old code waited for it.
> > - On a directory, a DACL with an ACE for the group but none for the own=
er,
> >   sent without a group SID, gives a default ACL with "user::---". The o=
wner
> >   then cannot open new files in it.
> >
> > I have a v5 that fixes both, and the first point above. Shall I send it=
, or
> > do you have other comments first?
> Thanks for checking these. I found one more case in patch 1/2.
>
> > + if (pa->e_tag =3D=3D ACL_GROUP_OBJ)
> > + *mode &=3D pa->e_perm << 3;
> What if an ACL_GROUP entry has the same gid as the file? If the file's
> gid is 1000, an ACL with group::---, group:1000:rw-, and mask::rw-
> still lets other members of group 1000 read and write. Here,
> get_group_mode() returns 000. If no new POSIX ACL is added, those
> members lose access when the old ACL is removed.
> >
> > Best,
> > Michalis
