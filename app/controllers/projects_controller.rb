class ProjectsController < ApplicationController
  allow_unauthenticated_access only: %i[ index ]
  before_action :check_authorization, only: %i[ edit update destroy ]

  def index
    @projects = Current.user.projects if authenticated?
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new params.expect(project: [ :title, :description ])
    @project.author = Current.user
    @project.users << Current.user

    if @project.save
      redirect_to @project
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])
    if @project.update(params.expect(project: [ :title, :description ]))
      redirect_to @project
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    Project.delete params[:id]
    redirect_to projects_path
  end

  private

  def check_authorization
    @project = Project.find(params[:id])
    if @project.author != Current.user
      redirect_to projects_path, alert: "You are not authorized to edit this project."
    end
  end
end
