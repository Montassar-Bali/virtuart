<?php

namespace App\Controller\User;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;

#[Route('/music')]
#[IsGranted('ROLE_USER')]
class MusicController extends AbstractController
{
    #[Route('', name: 'app_music_studio')]
    public function studio(): Response
    {
        return $this->render('music/studio.html.twig');
    }
}
